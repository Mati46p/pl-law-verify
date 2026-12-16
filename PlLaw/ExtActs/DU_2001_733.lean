import PlLaw.Ext

/-! DU/2001/733: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_733
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/84" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1987/165" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/787" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2021" => .uchylony
  | "DU/2021/2224" => .uchylony
  | "DU/2021/2268" => .uchylony
  | "DU/2021/485" => .uchylony
  | "DU/2022/1202" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/172" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2456" => .obowiazujacy
  | "DU/2022/2666" => .uchylony
  | "DU/2022/447" => .uchylony
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/975" => .obowiazujacy
  | "DU/2023/100" => .uchylony
  | "DU/2023/146" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/403" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/733"⟩, ⟨1, "DU/2022/975"⟩, ⟨2, "DU/2022/1561"⟩, ⟨3, "DU/2022/2456"⟩, ⟨5, "DU/2022/975"⟩, ⟨6, "DU/2022/1561"⟩, ⟨7, "DU/2022/2456"⟩, ⟨29, "DU/2022/807"⟩, ⟨29, "DU/2022/1561"⟩, ⟨29, "DU/2022/2456"⟩, ⟨29, "DU/2023/185"⟩, ⟨29, "DU/2021/11"⟩, ⟨29, "DU/1995/654"⟩, ⟨44, "DU/1995/654"⟩, ⟨46, "DU/1964/296"⟩, ⟨47, "DU/2022/1700"⟩, ⟨47, "DU/2022/2140"⟩, ⟨47, "DU/2023/403"⟩, ⟨47, "DU/2004/593"⟩, ⟨47, "DU/2011/887"⟩, ⟨156, "DU/1995/654"⟩, ⟨182, "DU/1995/654"⟩, ⟨183, "DU/1964/93"⟩, ⟨194, "DU/2023/173"⟩, ⟨194, "DU/2023/240"⟩, ⟨194, "DU/1997/776"⟩, ⟨206, "DU/1964/296"⟩, ⟨207, "DU/1964/296"⟩, ⟨219, "DU/2022/2337"⟩, ⟨219, "DU/2022/2339"⟩, ⟨219, "DU/2023/326"⟩, ⟨219, "DU/1964/93"⟩, ⟨233, "DU/2002/1679"⟩, ⟨257, "DU/1964/93"⟩, ⟨266, "DU/2002/1679"⟩, ⟨285, "DU/1964/93"⟩, ⟨292, "DU/2002/1679"⟩, ⟨295, "DU/1982/147"⟩, ⟨332, "DU/2022/1561"⟩, ⟨332, "DU/1996/32"⟩, ⟨333, "DU/2003/535"⟩, ⟨334, "DU/2003/535"⟩, ⟨373, "DU/2023/28"⟩, ⟨373, "DU/2015/1777"⟩, ⟨391, "DU/2022/1561"⟩, ⟨391, "DU/2022/2456"⟩, ⟨391, "DU/2001/734"⟩, ⟨392, "DU/2001/734"⟩, ⟨398, "DU/2001/734"⟩, ⟨446, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/172"⟩, ⟨29, "DU/2021/2224"⟩, ⟨29, "DU/2022/2666"⟩, ⟨46, "DU/2021/1805"⟩, ⟨47, "DU/2021/2268"⟩, ⟨47, "DU/2022/447"⟩, ⟨194, "DU/2023/100"⟩, ⟨219, "DU/2022/1360"⟩, ⟨233, "DU/2020/2207"⟩, ⟨295, "DU/2023/146"⟩, ⟨332, "DU/2022/1202"⟩, ⟨333, "DU/2022/1520"⟩, ⟨373, "DU/2021/485"⟩, ⟨391, "DU/2021/2021"⟩, ⟨446, "DU/1987/165"⟩, ⟨446, "DU/1974/84"⟩, ⟨473, "DU/1998/787"⟩, ⟨473, "DU/1994/509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_733
