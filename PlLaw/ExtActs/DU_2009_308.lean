import PlLaw.Ext

/-! DU/2009/308: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_308
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/282" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/2017" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/133" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1500" => .uchylony
  | "DU/2022/1523" => .uchylony
  | "DU/2022/1613" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2025" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2253" => .uchylony
  | "DU/2022/2283" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2342" => .uchylony
  | "DU/2022/2506" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/282" => .obowiazujacy
  | "DU/2022/924" => .uchylony
  | "DU/2023/146" => .uchylony
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2707"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2009/308"⟩, ⟨1, "DU/2022/2707"⟩, ⟨4, "DU/2022/2339"⟩, ⟨4, "DU/2022/2640"⟩, ⟨4, "DU/2022/2707"⟩, ⟨4, "DU/2023/180"⟩, ⟨4, "DU/1997/939"⟩, ⟨5, "DU/2012/855"⟩, ⟨6, "DU/2022/1488"⟩, ⟨6, "DU/2022/1933"⟩, ⟨6, "DU/2022/2185"⟩, ⟨6, "DU/2022/2640"⟩, ⟨6, "DU/2004/1546"⟩, ⟨7, "DU/2022/1488"⟩, ⟨7, "DU/2022/1933"⟩, ⟨7, "DU/2022/2185"⟩, ⟨7, "DU/2022/2640"⟩, ⟨7, "DU/2023/180"⟩, ⟨7, "DU/2005/1538"⟩, ⟨8, "DU/2022/2640"⟩, ⟨8, "DU/2015/1844"⟩, ⟨9, "DU/2022/2640"⟩, ⟨9, "DU/1997/934"⟩, ⟨10, "DU/2016/996"⟩, ⟨21, "DU/2022/2337"⟩, ⟨21, "DU/2022/2339"⟩, ⟨21, "DU/2023/326"⟩, ⟨21, "DU/2022/282"⟩, ⟨21, "DU/2018/2017"⟩, ⟨21, "DU/1964/93"⟩, ⟨21, "DU/1936/282"⟩, ⟨21, "DU/1996/703"⟩, ⟨21, "DU/2004/871"⟩, ⟨24, "DU/2022/2025"⟩, ⟨24, "DU/1997/938"⟩, ⟨29, "DU/1997/939"⟩, ⟨30, "DU/2012/855"⟩, ⟨31, "DU/2012/855"⟩, ⟨32, "DU/1997/939"⟩, ⟨38, "DU/1982/147"⟩, ⟨38, "DU/1996/703"⟩, ⟨42, "DU/1997/938"⟩, ⟨46, "DU/1997/938"⟩, ⟨47, "DU/1997/938"⟩, ⟨53, "DU/2023/28"⟩, ⟨53, "DU/2023/412"⟩, ⟨53, "DU/1997/484"⟩, ⟨70, "DU/2009/1240"⟩, ⟨72, "DU/2009/1240"⟩, ⟨101, "DU/2016/996"⟩, ⟨104, "DU/2004/871"⟩, ⟨104, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2506"⟩, ⟨4, "DU/2022/2324"⟩, ⟨5, "DU/2022/924"⟩, ⟨6, "DU/2022/1523"⟩, ⟨7, "DU/2022/1500"⟩, ⟨8, "DU/2022/2283"⟩, ⟨9, "DU/2022/2342"⟩, ⟨10, "DU/2022/2253"⟩, ⟨21, "DU/2022/1360"⟩, ⟨21, "DU/2022/133"⟩, ⟨38, "DU/2023/146"⟩, ⟨53, "DU/2022/1613"⟩, ⟨70, "DU/2022/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_308
