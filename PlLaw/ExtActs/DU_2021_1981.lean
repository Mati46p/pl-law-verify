import PlLaw.Ext

/-! DU/2021/1981: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1981
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2019/2407" => .uchylony
  | "DU/2020/111" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1876" => .uchylony
  | "DU/2020/2369" => .obowiazujacy
  | "DU/2020/821" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1243" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1286" => .uchylony
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1574" => .obowiazujacy
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1773" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/291" => .uchylony
  | "DU/2021/305" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/423" => .uchylony
  | "DU/2021/432" => .obowiazujacy
  | "DU/2021/573" => .uchylony
  | "DU/2021/584" => .uchylony
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/794" => .obowiazujacy
  | "DU/2021/803" => .obowiazujacy
  | "DU/2021/877" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1162"⟩, ⟨0, "DU/2016/195"⟩, ⟨88, "DU/1964/296"⟩, ⟨89, "DU/1966/151"⟩, ⟨90, "DU/2021/1163"⟩, ⟨90, "DU/2021/1243"⟩, ⟨90, "DU/2021/1551"⟩, ⟨90, "DU/2021/1574"⟩, ⟨90, "DU/2021/1834"⟩, ⟨90, "DU/1991/350"⟩, ⟨91, "DU/1996/32"⟩, ⟨92, "DU/1997/776"⟩, ⟨93, "DU/2021/432"⟩, ⟨93, "DU/2021/619"⟩, ⟨93, "DU/2021/1621"⟩, ⟨93, "DU/2021/1834"⟩, ⟨93, "DU/1998/887"⟩, ⟨94, "DU/2021/353"⟩, ⟨94, "DU/2021/794"⟩, ⟨94, "DU/2021/1621"⟩, ⟨94, "DU/1998/1118"⟩, ⟨101, "DU/2021/1162"⟩, ⟨101, "DU/2003/2255"⟩, ⟨104, "DU/2020/2369"⟩, ⟨104, "DU/2021/794"⟩, ⟨104, "DU/2021/803"⟩, ⟨104, "DU/2004/593"⟩, ⟨109, "DU/2021/1292"⟩, ⟨109, "DU/2021/1559"⟩, ⟨109, "DU/2021/1773"⟩, ⟨109, "DU/2021/1834"⟩, ⟨109, "DU/2004/2135"⟩, ⟨116, "DU/2021/1162"⟩, ⟨116, "DU/2007/1378"⟩, ⟨119, "DU/2021/1236"⟩, ⟨119, "DU/2021/1535"⟩, ⟨119, "DU/2021/1773"⟩, ⟨119, "DU/2021/1927"⟩, ⟨119, "DU/2009/1240"⟩, ⟨120, "DU/2021/619"⟩, ⟨120, "DU/2011/814"⟩, ⟨123, "DU/2021/159"⟩, ⟨123, "DU/2021/1006"⟩, ⟨123, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2407"⟩, ⟨88, "DU/2021/1805"⟩, ⟨89, "DU/2020/1427"⟩, ⟨90, "DU/2021/1128"⟩, ⟨91, "DU/2021/1286"⟩, ⟨92, "DU/2021/573"⟩, ⟨93, "DU/2021/423"⟩, ⟨94, "DU/2021/291"⟩, ⟨101, "DU/2020/111"⟩, ⟨104, "DU/2020/1876"⟩, ⟨109, "DU/2021/1285"⟩, ⟨116, "DU/2021/877"⟩, ⟨119, "DU/2021/305"⟩, ⟨120, "DU/2021/584"⟩, ⟨123, "DU/2020/821"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1981
