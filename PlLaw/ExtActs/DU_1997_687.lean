import PlLaw.Ext

/-! DU/1997/687: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_687
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/202" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/687" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2017/643" => .uchylony
  | "DU/2018/2170" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/505" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2018/2265"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/687"⟩, ⟨1, "DU/2018/2265"⟩, ⟨18, "DU/1994/591"⟩, ⟨23, "DU/2000/1037"⟩, ⟨35, "DU/2019/492"⟩, ⟨35, "DU/1996/561"⟩, ⟨36, "DU/1996/561"⟩, ⟨62, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/643"⟩, ⟨18, "DU/2019/351"⟩, ⟨23, "DU/2019/505"⟩, ⟨35, "DU/2018/2170"⟩, ⟨57, "DU/1983/202"⟩, ⟨67, "DU/1983/202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_687
