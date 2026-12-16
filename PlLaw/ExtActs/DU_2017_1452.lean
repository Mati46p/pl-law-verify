import PlLaw.Ext

/-! DU/2017/1452: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1452
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/437" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨94, "DU/1964/296"⟩, ⟨97, "DU/1997/557"⟩, ⟨114, "DU/1997/555"⟩, ⟨117, "DU/1997/753"⟩, ⟨145, "DU/2010/618"⟩, ⟨148, "DU/2011/714"⟩, ⟨151, "DU/2016/177"⟩, ⟨168, "DU/2016/178"⟩, ⟨169, "DU/2016/437"⟩, ⟨175, "DU/2017/38"⟩, ⟨198, "DU/1997/679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨135, "DU/1997/882"⟩, ⟨136, "DU/2002/2052"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1452
