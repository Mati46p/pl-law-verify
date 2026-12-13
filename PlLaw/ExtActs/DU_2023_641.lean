import PlLaw.Ext

/-! DU/2023/641: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_641
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1872" => .uchylony
  | "DU/2018/1969" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/1563" => .uchylony
  | "DU/2020/1329" => .uchylony
  | "DU/2020/2156" => .uchylony
  | "DU/2020/627" => .uchylony
  | "DU/2021/1140" => .uchylony
  | "DU/2021/1762" => .uchylony
  | "DU/2021/696" => .obowiazujacy
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1626" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1727" => .uchylony
  | "DU/2022/1730" => .obowiazujacy
  | "DU/2022/1732" => .uchylony
  | "DU/2022/1969" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2305" => .uchylony
  | "DU/2022/2470" => .uchylony
  | "DU/2022/2476" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/171" => .uchylony
  | "DU/2023/208" => .uchylony
  | "DU/2023/221" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/66" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2022/2140"⟩, ⟨0, "DU/2023/240"⟩, ⟨0, "DU/1974/141"⟩, ⟨87, "DU/2022/935"⟩, ⟨87, "DU/2022/1116"⟩, ⟨87, "DU/2022/1700"⟩, ⟨87, "DU/2022/1730"⟩, ⟨87, "DU/1982/19"⟩, ⟨91, "DU/2021/696"⟩, ⟨91, "DU/1987/123"⟩, ⟨94, "DU/1990/179"⟩, ⟨99, "DU/1990/462"⟩, ⟨104, "DU/2023/337"⟩, ⟨104, "DU/1991/24"⟩, ⟨108, "DU/1991/350"⟩, ⟨109, "DU/2023/240"⟩, ⟨109, "DU/2023/347"⟩, ⟨109, "DU/1991/400"⟩, ⟨117, "DU/2022/2476"⟩, ⟨117, "DU/2023/347"⟩, ⟨117, "DU/1994/214"⟩, ⟨120, "DU/1997/1080"⟩, ⟨123, "DU/2022/2140"⟩, ⟨123, "DU/2022/2476"⟩, ⟨123, "DU/1999/636"⟩, ⟨133, "DU/2003/844"⟩, ⟨139, "DU/2003/1608"⟩, ⟨143, "DU/2023/240"⟩, ⟨143, "DU/2023/347"⟩, ⟨143, "DU/2010/523"⟩, ⟨157, "DU/2010/1700"⟩, ⟨160, "DU/2016/868"⟩, ⟨164, "DU/2023/556"⟩, ⟨164, "DU/2023/588"⟩, ⟨164, "DU/2016/1947"⟩, ⟨173, "DU/2022/2600"⟩, ⟨173, "DU/2023/240"⟩, ⟨173, "DU/2023/347"⟩, ⟨173, "DU/2018/138"⟩, ⟨179, "DU/2023/240"⟩, ⟨179, "DU/2023/347"⟩, ⟨179, "DU/2018/729"⟩, ⟨298, "DU/2018/646"⟩, ⟨302, "DU/2023/347"⟩, ⟨302, "DU/2022/655"⟩, ⟨344, "DU/2022/2140"⟩, ⟨344, "DU/2016/1860"⟩, ⟨364, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1510"⟩, ⟨87, "DU/2021/1762"⟩, ⟨91, "DU/2020/627"⟩, ⟨94, "DU/2023/171"⟩, ⟨99, "DU/2022/1061"⟩, ⟨104, "DU/2023/208"⟩, ⟨108, "DU/2022/2647"⟩, ⟨109, "DU/2022/1969"⟩, ⟨117, "DU/2022/1626"⟩, ⟨120, "DU/2018/1872"⟩, ⟨123, "DU/2022/1732"⟩, ⟨133, "DU/2018/1969"⟩, ⟨139, "DU/2019/1563"⟩, ⟨143, "DU/2022/2470"⟩, ⟨157, "DU/2020/2156"⟩, ⟨160, "DU/2021/1140"⟩, ⟨164, "DU/2023/615"⟩, ⟨173, "DU/2023/66"⟩, ⟨179, "DU/2022/1727"⟩, ⟨298, "DU/2023/221"⟩, ⟨302, "DU/2022/2305"⟩, ⟨344, "DU/2020/1329"⟩, ⟨364, "DU/2022/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_641
