import PlLaw.Ext

/-! DU/1989/104: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_104
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1932/808" => .uchylony
  | "DU/1949/335" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2325" => .uchylony
  | "DU/2019/713" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1845" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/971" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1989/104"⟩, ⟨1, "DU/2020/695"⟩, ⟨2, "DU/2020/1086"⟩, ⟨4, "DU/2020/695"⟩, ⟨5, "DU/2020/1086"⟩, ⟨66, "DU/2008/1570"⟩, ⟨67, "DU/2008/1570"⟩, ⟨135, "DU/2020/875"⟩, ⟨135, "DU/2020/1086"⟩, ⟨135, "DU/2018/723"⟩, ⟨202, "DU/2002/1270"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/713"⟩, ⟨66, "DU/2020/1845"⟩, ⟨135, "DU/2020/971"⟩, ⟨202, "DU/2019/2325"⟩, ⟨273, "DU/1932/808"⟩, ⟨284, "DU/1932/808"⟩, ⟨285, "DU/1949/335"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_104
