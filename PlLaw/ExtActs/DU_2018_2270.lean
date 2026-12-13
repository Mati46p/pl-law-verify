import PlLaw.Ext

/-! DU/2018/2270: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2270
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2186" => .uchylony
  | "DU/2018/1182" => .uchylony
  | "DU/2018/1252" => .uchylony
  | "DU/2018/1316" => .uchylony
  | "DU/2018/1458" => .uchylony
  | "DU/2018/1608" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/1735" => .obowiazujacy
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/917" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/2011/1092"⟩, ⟨48, "DU/2018/1669"⟩, ⟨48, "DU/2018/1693"⟩, ⟨48, "DU/2018/2192"⟩, ⟨48, "DU/2005/114"⟩, ⟨49, "DU/2006/1592"⟩, ⟨50, "DU/2006/1592"⟩, ⟨53, "DU/1974/141"⟩, ⟨54, "DU/2018/2215"⟩, ⟨54, "DU/2000/306"⟩, ⟨97, "DU/1974/141"⟩, ⟨116, "DU/2009/1240"⟩, ⟨134, "DU/2018/1608"⟩, ⟨134, "DU/2018/1669"⟩, ⟨134, "DU/1994/163"⟩, ⟨140, "DU/2006/1592"⟩, ⟨143, "DU/2018/1669"⟩, ⟨143, "DU/2018/1735"⟩, ⟨143, "DU/2018/2024"⟩, ⟨143, "DU/2018/2243"⟩, ⟨143, "DU/2016/2259"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨48, "DU/2018/1458"⟩, ⟨49, "DU/2017/2186"⟩, ⟨53, "DU/2018/917"⟩, ⟨54, "DU/2018/1252"⟩, ⟨116, "DU/2017/2077"⟩, ⟨134, "DU/2018/1316"⟩, ⟨140, "DU/2017/2186"⟩, ⟨143, "DU/2018/1182"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2270
