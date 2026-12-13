import PlLaw.Ext

/-! DU/2007/1219: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1219
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2128" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2005/1420" => .uchylony
  | "DU/2006/1118" => .uchylony
  | "DU/2006/1163" => .uchylony
  | "DU/2006/1353" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨71, "DU/1994/414"⟩, ⟨79, "DU/2000/306"⟩, ⟨81, "DU/1995/792"⟩, ⟨81, "DU/2006/1353"⟩, ⟨82, "DU/2000/1037"⟩, ⟨155, "DU/1997/741"⟩, ⟨165, "DU/1997/741"⟩, ⟨172, "DU/2002/1270"⟩, ⟨177, "DU/1994/414"⟩, ⟨177, "DU/1960/168"⟩, ⟨178, "DU/1960/168"⟩, ⟨182, "DU/1997/741"⟩, ⟨184, "DU/1960/168"⟩, ⟨186, "DU/1991/464"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2005/1420"⟩, ⟨45, "DU/1996/493"⟩, ⟨71, "DU/2006/1118"⟩, ⟨91, "DU/2006/1163"⟩, ⟨91, "DU/2004/177"⟩, ⟨116, "DU/2004/177"⟩, ⟨155, "DU/2004/2603"⟩, ⟨177, "DU/2000/1071"⟩, ⟨186, "DU/2004/2128"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1219
