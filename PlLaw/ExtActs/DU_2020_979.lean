import PlLaw.Ext

/-! DU/2020/979: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_979
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2011/112" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2018/2188" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1504" => .obowiazujacy
  | "DU/2019/2005" => .obowiazujacy
  | "DU/2019/684" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/706" => .uchylony
  | "DU/2020/827" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2019/1504"⟩, ⟨2, "DU/2020/568"⟩, ⟨2, "DU/2011/112"⟩, ⟨7, "DU/2011/112"⟩, ⟨21, "DU/2011/112"⟩, ⟨29, "DU/2019/1051"⟩, ⟨29, "DU/2019/1495"⟩, ⟨29, "DU/2019/2005"⟩, ⟨29, "DU/2020/695"⟩, ⟨29, "DU/2012/1529"⟩, ⟨55, "DU/2011/112"⟩, ⟨62, "DU/2012/1529"⟩, ⟨65, "DU/2012/1529"⟩, ⟨80, "DU/2011/112"⟩, ⟨108, "DU/2012/1529"⟩, ⟨109, "DU/2012/1529"⟩, ⟨117, "DU/2011/112"⟩, ⟨119, "DU/2011/112"⟩, ⟨125, "DU/2011/112"⟩, ⟨126, "DU/2011/112"⟩, ⟨129, "DU/2011/112"⟩, ⟨130, "DU/2011/112"⟩, ⟨131, "DU/2011/112"⟩, ⟨132, "DU/2011/112"⟩, ⟨133, "DU/2011/112"⟩, ⟨134, "DU/2011/112"⟩, ⟨136, "DU/2011/112"⟩, ⟨138, "DU/2011/112"⟩, ⟨155, "DU/2011/112"⟩, ⟨156, "DU/2011/112"⟩, ⟨157, "DU/2011/112"⟩, ⟨163, "DU/2011/112"⟩, ⟨167, "DU/2020/695"⟩, ⟨167, "DU/2020/875"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2019/684"⟩, ⟨21, "DU/2020/706"⟩, ⟨29, "DU/2018/2188"⟩, ⟨166, "DU/2020/827"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_979
