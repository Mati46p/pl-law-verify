import PlLaw.Ext

/-! DU/2022/2731: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2731
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/550" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2010/618"⟩, ⟨5, "DU/1980/18"⟩, ⟨7, "DU/2010/618"⟩, ⟨10, "DU/2011/654"⟩, ⟨12, "DU/2016/904"⟩, ⟨17, "DU/2018/1668"⟩, ⟨22, "DU/2018/1668"⟩, ⟨25, "DU/2010/618"⟩, ⟨27, "DU/1996/492"⟩, ⟨36, "DU/2006/550"⟩, ⟨42, "DU/2011/654"⟩, ⟨53, "DU/1997/152"⟩, ⟨61, "DU/2005/114"⟩, ⟨62, "DU/2006/1592"⟩, ⟨67, "DU/1974/141"⟩, ⟨69, "DU/2000/306"⟩, ⟨75, "DU/2006/1592"⟩, ⟨88, "DU/1974/141"⟩, ⟨111, "DU/2010/618"⟩, ⟨121, "DU/2010/618"⟩, ⟨122, "DU/2018/1668"⟩, ⟨148, "DU/2011/654"⟩, ⟨157, "DU/1974/141"⟩, ⟨164, "DU/1974/141"⟩, ⟨169, "DU/2006/1592"⟩, ⟨171, "DU/2006/1592"⟩, ⟨173, "DU/2010/618"⟩, ⟨178, "DU/2018/1668"⟩, ⟨181, "DU/2024/1897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2731
