import PlLaw.Ext

/-! DU/2017/1428: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1428
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2016/1345" => .uchylony
  | "DU/2016/1518" => .uchylony
  | "DU/2016/157" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1605" => .obowiazujacy
  | "DU/2016/162" => .uchylony
  | "DU/2016/1666" => .uchylony
  | "DU/2016/1793" => .uchylony
  | "DU/2016/1807" => .obowiazujacy
  | "DU/2016/1842" => .uchylony
  | "DU/2016/1923" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2032" => .uchylony
  | "DU/2016/2046" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/716" => .uchylony
  | "DU/2016/785" => .uchylony
  | "DU/2016/930" => .uchylony
  | "DU/2016/963" => .uchylony
  | "DU/2017/1065" => .uchylony
  | "DU/2017/1282" => .obowiazujacy
  | "DU/2017/1292" => .obowiazujacy
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/245" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/489" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/777" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | "DU/2017/952" => .obowiazujacy
  | "DU/2017/962" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2016/1923"⟩, ⟨0, "DU/2017/624"⟩, ⟨0, "DU/2017/1282"⟩, ⟨0, "DU/1991/31"⟩, ⟨1, "DU/1991/350"⟩, ⟨4, "DU/2016/1948"⟩, ⟨4, "DU/2017/777"⟩, ⟨4, "DU/2017/935"⟩, ⟨4, "DU/1997/776"⟩, ⟨9, "DU/2017/648"⟩, ⟨9, "DU/2017/768"⟩, ⟨9, "DU/2017/935"⟩, ⟨9, "DU/1997/926"⟩, ⟨12, "DU/1998/887"⟩, ⟨13, "DU/2016/1579"⟩, ⟨13, "DU/2017/60"⟩, ⟨13, "DU/2017/624"⟩, ⟨13, "DU/2017/777"⟩, ⟨13, "DU/2017/1321"⟩, ⟨13, "DU/2003/2255"⟩, ⟨62, "DU/2004/593"⟩, ⟨65, "DU/2017/1292"⟩, ⟨65, "DU/2017/1321"⟩, ⟨68, "DU/2004/2135"⟩, ⟨76, "DU/2017/624"⟩, ⟨76, "DU/2017/777"⟩, ⟨76, "DU/2017/952"⟩, ⟨76, "DU/2007/1378"⟩, ⟨108, "DU/2017/60"⟩, ⟨108, "DU/2011/235"⟩, ⟨189, "DU/2016/972"⟩, ⟨189, "DU/2014/567"⟩, ⟨197, "DU/2016/1579"⟩, ⟨197, "DU/2017/777"⟩, ⟨197, "DU/2014/1863"⟩, ⟨235, "DU/2016/195"⟩, ⟨235, "DU/2016/1579"⟩, ⟨235, "DU/2017/60"⟩, ⟨235, "DU/2017/245"⟩, ⟨235, "DU/2017/624"⟩, ⟨235, "DU/2017/777"⟩, ⟨283, "DU/2017/777"⟩, ⟨308, "DU/2016/1605"⟩, ⟨308, "DU/2016/1807"⟩, ⟨308, "DU/2016/1948"⟩, ⟨308, "DU/2016/2260"⟩, ⟨308, "DU/2017/379"⟩, ⟨308, "DU/2008/1505"⟩, ⟨318, "DU/2016/2138"⟩, ⟨318, "DU/2016/2255"⟩, ⟨318, "DU/2017/60"⟩, ⟨318, "DU/2017/962"⟩, ⟨318, "DU/1974/141"⟩, ⟨320, "DU/2008/1505"⟩, ⟨330, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/716"⟩, ⟨1, "DU/2016/2032"⟩, ⟨4, "DU/2016/2046"⟩, ⟨9, "DU/2017/201"⟩, ⟨12, "DU/2016/963"⟩, ⟨13, "DU/2016/1518"⟩, ⟨62, "DU/2016/930"⟩, ⟨65, "DU/2017/1065"⟩, ⟨65, "DU/2004/1001"⟩, ⟨68, "DU/2016/1793"⟩, ⟨73, "DU/2016/1842"⟩, ⟨73, "DU/2005/1365"⟩, ⟨76, "DU/2017/489"⟩, ⟨108, "DU/2016/157"⟩, ⟨189, "DU/2016/162"⟩, ⟨197, "DU/2016/785"⟩, ⟨308, "DU/2016/1345"⟩, ⟨318, "DU/2016/1666"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1428
