import PlLaw.Ext

/-! DU/2019/1590: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1590
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1087" => .obowiazujacy
  | "DU/2015/1991" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/823" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/2429" => .obowiazujacy
  | "DU/2018/697" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/152"⟩, ⟨3, "DU/1998/887"⟩, ⟨4, "DU/1999/636"⟩, ⟨13, "DU/2001/1381"⟩, ⟨45, "DU/2004/2135"⟩, ⟨118, "DU/2005/565"⟩, ⟨137, "DU/2006/1410"⟩, ⟨143, "DU/2009/417"⟩, ⟨144, "DU/2011/657"⟩, ⟨227, "DU/2011/696"⟩, ⟨243, "DU/2011/1039"⟩, ⟨248, "DU/2015/1087"⟩, ⟨249, "DU/2015/1991"⟩, ⟨252, "DU/2016/823"⟩, ⟨255, "DU/2016/1579"⟩, ⟨258, "DU/2017/2217"⟩, ⟨259, "DU/2011/657"⟩, ⟨266, "DU/2018/697"⟩, ⟨267, "DU/2018/2429"⟩, ⟨293, "DU/2011/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1590
