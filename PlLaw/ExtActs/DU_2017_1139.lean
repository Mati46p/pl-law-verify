import PlLaw.Ext

/-! DU/2017/1139: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1139
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/1418" => .obowiazujacy
  | "DU/2015/694" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1793" => .uchylony
  | "DU/2016/1999" => .uchylony
  | "DU/2016/2062" => .uchylony
  | "DU/2016/2103" => .obowiazujacy
  | "DU/2016/2149" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/233" => .uchylony
  | "DU/2016/296" => .uchylony
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/633" => .obowiazujacy
  | "DU/2016/976" => .uchylony
  | "DU/2017/146" => .uchylony
  | "DU/2017/246" => .uchylony
  | "DU/2017/38" => .obowiazujacy
  | "DU/2017/847" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/157"⟩, ⟨93, "DU/2001/1070"⟩, ⟨196, "DU/2016/2261"⟩, ⟨196, "DU/1982/124"⟩, ⟨197, "DU/2016/1579"⟩, ⟨197, "DU/2016/2261"⟩, ⟨197, "DU/1982/145"⟩, ⟨198, "DU/1998/1125"⟩, ⟨201, "DU/2016/1579"⟩, ⟨201, "DU/2000/718"⟩, ⟨202, "DU/2004/2135"⟩, ⟨205, "DU/2016/2261"⟩, ⟨205, "DU/2011/714"⟩, ⟨216, "DU/2015/694"⟩, ⟨216, "DU/2016/633"⟩, ⟨217, "DU/2015/1224"⟩, ⟨217, "DU/2016/633"⟩, ⟨218, "DU/2015/1418"⟩, ⟨219, "DU/2016/177"⟩, ⟨219, "DU/2016/1579"⟩, ⟨219, "DU/2016/2103"⟩, ⟨219, "DU/2016/2149"⟩, ⟨219, "DU/2016/2261"⟩, ⟨219, "DU/2017/38"⟩, ⟨235, "DU/2016/437"⟩, ⟨235, "DU/2016/2103"⟩, ⟨275, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/146"⟩, ⟨93, "DU/2016/2062"⟩, ⟨196, "DU/2016/1999"⟩, ⟨197, "DU/2016/233"⟩, ⟨198, "DU/2017/246"⟩, ⟨201, "DU/2016/296"⟩, ⟨202, "DU/2016/1793"⟩, ⟨205, "DU/2016/976"⟩, ⟨275, "DU/2017/847"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1139
