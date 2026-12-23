import PlLaw.Ext

/-! DU/2008/1055: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1055
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/24" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2021/234"⟩, ⟨56, "DU/1997/740"⟩, ⟨210, "DU/2009/206"⟩, ⟨232, "DU/2009/206"⟩, ⟨243, "DU/2009/206"⟩, ⟨266, "DU/2016/904"⟩, ⟨267, "DU/2007/590"⟩, ⟨279, "DU/2024/1221"⟩, ⟨280, "DU/1991/131"⟩, ⟨292, "DU/2007/590"⟩, ⟨295, "DU/2007/590"⟩, ⟨338, "DU/2002/1204"⟩, ⟨340, "DU/2002/1204"⟩, ⟨343, "DU/2002/1204"⟩, ⟨346, "DU/2002/1204"⟩, ⟨347, "DU/1997/553"⟩, ⟨369, "DU/2016/904"⟩, ⟨377, "DU/1984/24"⟩, ⟨381, "DU/2011/654"⟩, ⟨399, "DU/2013/628"⟩, ⟨399, "DU/1997/740"⟩, ⟨400, "DU/2013/628"⟩, ⟨460, "DU/1997/740"⟩, ⟨466, "DU/1997/740"⟩, ⟨467, "DU/1997/740"⟩, ⟨472, "DU/1997/740"⟩, ⟨474, "DU/1997/740"⟩, ⟨477, "DU/1997/740"⟩, ⟨478, "DU/2018/646"⟩, ⟨492, "DU/2011/1368"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1055
