import PlLaw.Ext

/-! DU/2021/54: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_54
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2019/2325" => .uchylony
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/110" => .uchylony
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/1430" => .uchylony
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/2268" => .uchylony
  | "DU/2020/2299" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2338" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/470" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/471"⟩, ⟨0, "DU/2020/1087"⟩, ⟨0, "DU/2020/2338"⟩, ⟨0, "DU/1985/60"⟩, ⟨4, "DU/2020/695"⟩, ⟨4, "DU/2020/1298"⟩, ⟨4, "DU/2020/2320"⟩, ⟨4, "DU/1960/168"⟩, ⟨9, "DU/2020/284"⟩, ⟨9, "DU/2020/568"⟩, ⟨9, "DU/2020/695"⟩, ⟨9, "DU/2020/1087"⟩, ⟨9, "DU/2020/1517"⟩, ⟨9, "DU/1997/602"⟩, ⟨51, "DU/2020/2299"⟩, ⟨51, "DU/2020/2320"⟩, ⟨51, "DU/2002/1270"⟩, ⟨54, "DU/2020/1747"⟩, ⟨54, "DU/2020/2338"⟩, ⟨54, "DU/2018/2161"⟩, ⟨106, "DU/1994/627"⟩, ⟨107, "DU/2020/695"⟩, ⟨107, "DU/2020/1298"⟩, ⟨107, "DU/2020/2320"⟩, ⟨107, "DU/1960/168"⟩, ⟨108, "DU/1960/168"⟩, ⟨118, "DU/1994/627"⟩, ⟨119, "DU/2020/2299"⟩, ⟨119, "DU/2020/2320"⟩, ⟨119, "DU/2002/1270"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/470"⟩, ⟨4, "DU/2020/256"⟩, ⟨9, "DU/2020/110"⟩, ⟨51, "DU/2019/2325"⟩, ⟨54, "DU/2020/1430"⟩, ⟨106, "DU/2020/2268"⟩, ⟨107, "DU/2020/256"⟩, ⟨119, "DU/2019/2325"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_54
