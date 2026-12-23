import PlLaw.Ext

/-! DU/2021/1997: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1997
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1371"⟩, ⟨63, "DU/1997/602"⟩, ⟨100, "DU/1997/593"⟩, ⟨101, "DU/2011/151"⟩, ⟨120, "DU/1974/141"⟩, ⟨176, "DU/2015/541"⟩, ⟨177, "DU/2015/1273"⟩, ⟨178, "DU/2018/957"⟩, ⟨179, "DU/2019/53"⟩, ⟨220, "DU/2011/814"⟩, ⟨288, "DU/2017/59"⟩, ⟨289, "DU/2017/59"⟩, ⟨290, "DU/2017/59"⟩, ⟨291, "DU/2017/59"⟩, ⟨292, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1997
