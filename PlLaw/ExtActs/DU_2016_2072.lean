import PlLaw.Ext

/-! DU/2016/2072: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2072
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2016/2072" => .obowiazujacy
  | "DU/2018/1915" => .uchylony
  | "DU/2018/1987" => .uchylony
  | "DU/2018/2399" => .obowiazujacy
  | "DU/2018/577" => .uchylony
  | "DU/2018/580" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1255" => .obowiazujacy
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/150" => .obowiazujacy
  | "DU/2019/1694" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2019/52" => .uchylony
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/679" => .obowiazujacy
  | "DU/2019/785" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2016/2072"⟩, ⟨0, "DU/2019/125"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2019/125"⟩, ⟨138, "DU/2019/55"⟩, ⟨138, "DU/2019/60"⟩, ⟨138, "DU/2019/125"⟩, ⟨138, "DU/2019/1469"⟩, ⟨138, "DU/2019/1495"⟩, ⟨138, "DU/2001/1070"⟩, ⟨139, "DU/2019/1043"⟩, ⟨139, "DU/2019/1820"⟩, ⟨139, "DU/1982/214"⟩, ⟨196, "DU/2001/1070"⟩, ⟨197, "DU/1998/1125"⟩, ⟨220, "DU/2001/1070"⟩, ⟨221, "DU/1964/296"⟩, ⟨449, "DU/2005/1398"⟩, ⟨471, "DU/2018/2399"⟩, ⟨471, "DU/2019/150"⟩, ⟨471, "DU/2019/679"⟩, ⟨471, "DU/2019/1255"⟩, ⟨471, "DU/2019/1694"⟩, ⟨471, "DU/1997/555"⟩, ⟨472, "DU/1997/555"⟩, ⟨475, "DU/1997/604"⟩, ⟨532, "DU/2001/1070"⟩, ⟨604, "DU/2019/1461"⟩, ⟨604, "DU/2000/718"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨138, "DU/2019/52"⟩, ⟨139, "DU/2018/1915"⟩, ⟨197, "DU/2018/577"⟩, ⟨221, "DU/2019/1460"⟩, ⟨449, "DU/2019/785"⟩, ⟨471, "DU/2018/1987"⟩, ⟨475, "DU/2018/580"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2072
