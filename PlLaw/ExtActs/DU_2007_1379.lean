import PlLaw.Ext

/-! DU/2007/1379: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1379
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/2037" => .uchylony
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1994/591"⟩, ⟨19, "DU/2011/981"⟩, ⟨27, "DU/2009/1240"⟩, ⟨45, "DU/1998/887"⟩, ⟨45, "DU/2020/374"⟩, ⟨49, "DU/2019/1572"⟩, ⟨52, "DU/2019/1572"⟩, ⟨53, "DU/1992/86"⟩, ⟨66, "DU/2011/981"⟩, ⟨67, "DU/1992/86"⟩, ⟨78, "DU/2019/2019"⟩, ⟨107, "DU/1992/86"⟩, ⟨108, "DU/1992/86"⟩, ⟨109, "DU/1994/591"⟩, ⟨111, "DU/1992/86"⟩, ⟨112, "DU/1992/86"⟩, ⟨113, "DU/1994/591"⟩, ⟨115, "DU/2011/981"⟩, ⟨118, "DU/2011/981"⟩, ⟨119, "DU/2011/981"⟩, ⟨121, "DU/1974/141"⟩, ⟨122, "DU/1974/141"⟩, ⟨124, "DU/1997/741"⟩, ⟨125, "DU/2003/592"⟩, ⟨128, "DU/2011/981"⟩, ⟨145, "DU/2003/844"⟩, ⟨159, "DU/2003/844"⟩, ⟨166, "DU/1998/1118"⟩, ⟨167, "DU/1998/1118"⟩, ⟨169, "DU/2008/1656"⟩, ⟨178, "DU/2005/565"⟩, ⟨191, "DU/2005/565"⟩, ⟨197, "DU/2005/565"⟩, ⟨203, "DU/2008/1656"⟩, ⟨261, "DU/2003/844"⟩, ⟨306, "DU/2003/844"⟩, ⟨371, "DU/1996/561"⟩, ⟨376, "DU/1997/741"⟩, ⟨414, "DU/2000/1037"⟩, ⟨428, "DU/2009/1240"⟩, ⟨440, "DU/2000/1037"⟩, ⟨454, "DU/2009/1240"⟩, ⟨463, "DU/2016/2259"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨356, "DU/1990/19"⟩, ⟨467, "DU/1998/1112"⟩, ⟨467, "DU/2003/2037"⟩, ⟨469, "DU/2003/2037"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1379
