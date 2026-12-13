import PlLaw.Ext

/-! DU/2016/1955: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1955
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2016/1310" => .uchylony
  | "DU/2016/1318" => .uchylony
  | "DU/2016/1643" => .uchylony
  | "DU/2016/1782" => .uchylony
  | "DU/2016/1897" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/740" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/1990/179"⟩, ⟨3, "DU/2016/1948"⟩, ⟨3, "DU/1990/462"⟩, ⟨6, "DU/2016/1948"⟩, ⟨6, "DU/2002/676"⟩, ⟨9, "DU/2016/1948"⟩, ⟨9, "DU/2006/708"⟩, ⟨12, "DU/1974/141"⟩, ⟨13, "DU/2016/904"⟩, ⟨13, "DU/2016/960"⟩, ⟨13, "DU/2006/710"⟩, ⟨16, "DU/1974/141"⟩, ⟨17, "DU/2006/709"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1782"⟩, ⟨3, "DU/2016/1643"⟩, ⟨6, "DU/2016/1897"⟩, ⟨9, "DU/2016/1310"⟩, ⟨13, "DU/2016/740"⟩, ⟨17, "DU/2016/1318"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1955
