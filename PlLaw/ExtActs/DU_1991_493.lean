import PlLaw.Ext

/-! DU/1991/493: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_493
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1962/48" => .uchylony
  | "DU/1968/63" => .uchylony
  | "DU/1968/64" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/129" => .uchylony
  | "DU/1984/304" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1989/261" => .uchylony
  | "DU/1989/389" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/417" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1990/198"⟩, ⟨5, "DU/1991/179"⟩, ⟨162, "DU/1983/173"⟩, ⟨162, "DU/1989/192"⟩, ⟨162, "DU/1990/198"⟩, ⟨162, "DU/1990/322"⟩, ⟨162, "DU/1989/155"⟩, ⟨177, "DU/1988/132"⟩, ⟨177, "DU/1989/192"⟩, ⟨177, "DU/1990/198"⟩, ⟨178, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1988/324"⟩, ⟨5, "DU/1990/149"⟩, ⟨5, "DU/1990/504"⟩, ⟨5, "DU/1991/128"⟩, ⟨5, "DU/1991/321"⟩, ⟨5, "DU/1991/452"⟩, ⟨5, "DU/1991/457"⟩, ⟨5, "DU/1991/460"⟩, ⟨132, "DU/1989/24"⟩, ⟨132, "DU/1989/261"⟩, ⟨132, "DU/1989/389"⟩, ⟨132, "DU/1990/417"⟩, ⟨162, "DU/1962/48"⟩, ⟨162, "DU/1968/63"⟩, ⟨162, "DU/1984/129"⟩, ⟨176, "DU/1968/64"⟩, ⟨177, "DU/1984/129"⟩, ⟨177, "DU/1989/24"⟩, ⟨178, "DU/1984/304"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_493
