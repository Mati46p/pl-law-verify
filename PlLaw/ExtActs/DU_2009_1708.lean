import PlLaw.Ext

/-! DU/2009/1708: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1708
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/32" => .uchylony
  | "DU/1934/976" => .uchylony
  | "DU/1938/628" => .uchylony
  | "DU/1947/104" => .obowiazujacy
  | "DU/1950/458" => .uchylony
  | "DU/1956/61" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1993/78" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1509" => .uchylony
  | "DU/2019/965" => .uchylony
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1444" => .uchylony
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2176" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2345" => .obowiazujacy
  | "DU/2020/2401" => .obowiazujacy
  | "DU/2020/849" => .uchylony
  | "DU/2020/870" => .uchylony
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1023" => .obowiazujacy
  | "DU/2021/534" => .uchylony
  | "DU/2021/666" => .uchylony
  | "DU/2021/670" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2021/790" => .uchylony
  | "DU/2021/952" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2009/1708"⟩, ⟨1, "DU/2020/1291"⟩, ⟨1, "DU/2020/1493"⟩, ⟨1, "DU/2020/2345"⟩, ⟨2, "DU/2020/2112"⟩, ⟨3, "DU/2020/2401"⟩, ⟨5, "DU/2020/1291"⟩, ⟨5, "DU/2020/1493"⟩, ⟨5, "DU/2020/2345"⟩, ⟨6, "DU/2020/2112"⟩, ⟨7, "DU/2020/2401"⟩, ⟨50, "DU/2009/417"⟩, ⟨60, "DU/1997/152"⟩, ⟨79, "DU/1997/152"⟩, ⟨103, "DU/1974/141"⟩, ⟨125, "DU/2020/1517"⟩, ⟨125, "DU/2021/1023"⟩, ⟨125, "DU/1997/553"⟩, ⟨179, "DU/1960/168"⟩, ⟨180, "DU/1980/18"⟩, ⟨226, "DU/1997/152"⟩, ⟨235, "DU/1997/152"⟩, ⟨329, "DU/2011/657"⟩, ⟨335, "DU/1997/152"⟩, ⟨344, "DU/1997/152"⟩, ⟨397, "DU/2021/952"⟩, ⟨397, "DU/2021/1005"⟩, ⟨397, "DU/2005/565"⟩, ⟨410, "DU/1997/152"⟩, ⟨411, "DU/1997/152"⟩, ⟨440, "DU/1950/489"⟩, ⟨440, "DU/1993/78"⟩, ⟨440, "DU/1947/104"⟩, ⟨458, "DU/2020/2112"⟩, ⟨458, "DU/2020/2320"⟩, ⟨458, "DU/1999/636"⟩, ⟨469, "DU/2001/1198"⟩, ⟨601, "DU/1997/152"⟩, ⟨657, "DU/2021/1023"⟩, ⟨657, "DU/1997/555"⟩, ⟨664, "DU/1997/152"⟩, ⟨674, "DU/1997/555"⟩, ⟨686, "DU/1997/555"⟩, ⟨689, "DU/1997/555"⟩, ⟨746, "DU/1997/555"⟩, ⟨753, "DU/1997/555"⟩, ⟨755, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/965"⟩, ⟨50, "DU/2020/849"⟩, ⟨60, "DU/2021/790"⟩, ⟨103, "DU/2020/1320"⟩, ⟨125, "DU/2020/1444"⟩, ⟨179, "DU/2021/735"⟩, ⟨180, "DU/2019/1509"⟩, ⟨329, "DU/2021/666"⟩, ⟨397, "DU/2021/670"⟩, ⟨440, "DU/1950/458"⟩, ⟨440, "DU/1956/61"⟩, ⟨440, "DU/1989/158"⟩, ⟨440, "DU/1934/32"⟩, ⟨440, "DU/1934/976"⟩, ⟨440, "DU/1938/628"⟩, ⟨458, "DU/2020/870"⟩, ⟨469, "DU/2020/2176"⟩, ⟨657, "DU/2021/534"⟩, ⟨819, "DU/1989/158"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1708
