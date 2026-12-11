import Mathlib

def wishpool_target_prop : Prop :=
  let perfect := fun (n : ℕ) (adj : Fin n → Fin n → Bool) =>
    ∀ (m : ℕ) (vertices : Fin m → Fin n), Function.Injective vertices →
      ∃ k : ℕ,
        (∃ color : Fin m → Fin k,
          ∀ i j, adj (vertices i) (vertices j) = true → color i ≠ color j) ∧
        (∃ clique : Fin k → Fin m, Function.Injective clique ∧
          ∀ i j, i ≠ j → adj (vertices (clique i)) (vertices (clique j)) = true)
  let cograph := fun (n : ℕ) (adj : Fin n → Fin n → Bool) =>
    ¬ (∃ path : Fin 4 → Fin n, Function.Injective path ∧
      ∀ i j, adj (path i) (path j) = true ↔ i.val + 1 = j.val ∨ j.val + 1 = i.val)
  let chordal := fun (n : ℕ) (adj : Fin n → Fin n → Bool) =>
    ∀ k : ℕ, 4 ≤ k →
      ¬ (∃ cycle : Fin k → Fin n, Function.Injective cycle ∧
        ∀ i j, adj (cycle i) (cycle j) = true ↔
          (i.val + 1) % k = j.val ∨ (j.val + 1) % k = i.val)
  let groupMul := fun (α : Type) (group : Group α) (a b : α) =>
    letI : Group α := group
    a * b
  let realizes := fun (n : ℕ) (adj : Fin n → Fin n → Bool) =>
    ∃ group : Group (Fin n),
      ∀ i j : Fin n, adj i j = true ↔
        i ≠ j ∧ groupMul (Fin n) group i j = groupMul (Fin n) group j i
  ∃ stateCount extraSymbols coefficient degree : ℕ,
    let State := Option Bool ⊕ Fin stateCount
    let Symbol := Option Bool ⊕ Fin extraSymbols
    let Configuration := State × ℤ × (ℤ → Symbol)
    ∃ transition : State → Symbol → State × Symbol × Bool,
      let start : State := Sum.inl none
      let accept : State := Sum.inl (some true)
      let reject : State := Sum.inl (some false)
      let step : Configuration → Configuration := fun config =>
        let (state, head, tape) := config
        if state = accept ∨ state = reject then config
        else
          let (nextState, written, moveRight) := transition state (tape head)
          let nextHead := if moveRight then head + 1 else head - 1
          (nextState, nextHead, fun p => if p = head then written else tape p)
      ∀ (n : ℕ) (adj : Fin n → Fin n → Bool),
        (∀ i, adj i i = false) →
        (∀ i j, adj i j = adj j i) →
        (perfect n adj ∨ cograph n adj ∨ chordal n adj) →
        let input := List.replicate n true ++ [false] ++
          (List.ofFn (fun row : Fin n => List.ofFn (adj row))).flatten
        let initialTape : ℤ → Symbol := fun p =>
          if 0 ≤ p then Sum.inl (input[p.toNat]?) else Sum.inl none
        let bound := coefficient * (input.length + 1) ^ degree
        let finalConfig := Nat.rec (motive := fun _ => Configuration)
          (start, 0, initialTape) (fun _ config => step config) bound
        (finalConfig.1 = accept ∨ finalConfig.1 = reject) ∧
          (finalConfig.1 = accept ↔ realizes n adj)
