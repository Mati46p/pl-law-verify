import PlLaw.Ext

/-! DU/2021/11: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_11
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1533" => .uchylony
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/756" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨1, "DU/1966/151"⟩, ⟨2, "DU/1990/462"⟩, ⟨3, "DU/1992/86"⟩, ⟨4, "DU/1994/388"⟩, ⟨5, "DU/1994/414"⟩, ⟨14, "DU/1985/60"⟩, ⟨70, "DU/1995/654"⟩, ⟨82, "DU/2017/1529"⟩, ⟨122, "DU/1996/32"⟩, ⟨130, "DU/1997/741"⟩, ⟨131, "DU/2001/27"⟩, ⟨135, "DU/2001/734"⟩, ⟨175, "DU/2001/733"⟩, ⟨189, "DU/2003/717"⟩, ⟨240, "DU/2008/1459"⟩, ⟨241, "DU/2009/340"⟩, ⟨242, "DU/2015/1322"⟩, ⟨243, "DU/2015/1925"⟩, ⟨244, "DU/2015/1777"⟩, ⟨247, "DU/2017/1529"⟩, ⟨294, "DU/2018/138"⟩, ⟨295, "DU/2018/756"⟩, ⟨295, "DU/1964/93"⟩, ⟨296, "DU/2018/1540"⟩, ⟨322, "DU/2020/374"⟩, ⟨333, "DU/2001/734"⟩, ⟨335, "DU/2001/734"⟩, ⟨336, "DU/2001/734"⟩, ⟨337, "DU/2001/734"⟩, ⟨338, "DU/2001/734"⟩, ⟨343, "DU/2001/734"⟩, ⟨368, "DU/2020/568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨366, "DU/2003/1966"⟩, ⟨446, "DU/2004/1533"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_11
