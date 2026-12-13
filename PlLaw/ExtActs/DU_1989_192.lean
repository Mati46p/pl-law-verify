import PlLaw.Ext

/-! DU/1989/192: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_192
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1947/414" => .uchylony
  | "DU/1948/434" => .uchylony
  | "DU/1949/494" => .uchylony
  | "DU/1950/108" => .uchylony
  | "DU/1950/170" => .uchylony
  | "DU/1950/327" => .uchylony
  | "DU/1950/333" => .uchylony
  | "DU/1950/448" => .uchylony
  | "DU/1951/2" => .uchylony
  | "DU/1952/171" => .uchylony
  | "DU/1952/182" => .uchylony
  | "DU/1952/234" => .uchylony
  | "DU/1953/144" => .uchylony
  | "DU/1954/160" => .uchylony
  | "DU/1955/35" => .uchylony
  | "DU/1955/67" => .uchylony
  | "DU/1956/52" => .uchylony
  | "DU/1958/338" => .uchylony
  | "DU/1959/170" => .uchylony
  | "DU/1959/436" => .uchylony
  | "DU/1959/70" => .uchylony
  | "DU/1960/163" => .uchylony
  | "DU/1960/303" => .uchylony
  | "DU/1960/64" => .uchylony
  | "DU/1961/160" => .uchylony
  | "DU/1961/318" => .uchylony
  | "DU/1961/320" => .obowiazujacy
  | "DU/1961/42" => .uchylony
  | "DU/1961/43" => .uchylony
  | "DU/1961/55" => .uchylony
  | "DU/1962/153" => .uchylony
  | "DU/1962/173" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1963/279" => .uchylony
  | "DU/1964/51" => .uchylony
  | "DU/1966/148" => .uchylony
  | "DU/1966/150" => .uchylony
  | "DU/1968/63" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1970/35" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1971/117" => .uchylony
  | "DU/1971/118" => .uchylony
  | "DU/1971/249" => .uchylony
  | "DU/1972/114" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1972/342" => .uchylony
  | "DU/1972/345" => .uchylony
  | "DU/1972/83" => .uchylony
  | "DU/1973/89" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/142" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1974/280" => .uchylony
  | "DU/1974/282" => .uchylony
  | "DU/1974/319" => .uchylony
  | "DU/1974/84" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1975/105" => .uchylony
  | "DU/1975/106" => .uchylony
  | "DU/1975/184" => .uchylony
  | "DU/1975/230" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1977/164" => .uchylony
  | "DU/1978/12" => .uchylony
  | "DU/1979/97" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1981/23" => .uchylony
  | "DU/1981/58" => .obowiazujacy
  | "DU/1982/113" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/291" => .uchylony
  | "DU/1982/51" => .uchylony
  | "DU/1982/54" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1982/58" => .uchylony
  | "DU/1983/143" => .uchylony
  | "DU/1983/144" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1983/188" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1983/210" => .uchylony
  | "DU/1983/32" => .uchylony
  | "DU/1983/33" => .obowiazujacy
  | "DU/1983/334" => .uchylony
  | "DU/1983/35" => .uchylony
  | "DU/1983/78" => .uchylony
  | "DU/1983/79" => .uchylony
  | "DU/1984/129" => .uchylony
  | "DU/1984/149" => .uchylony
  | "DU/1984/174" => .uchylony
  | "DU/1984/181" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1984/186" => .uchylony
  | "DU/1984/25" => .uchylony
  | "DU/1984/253" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1984/304" => .uchylony
  | "DU/1984/96" => .uchylony
  | "DU/1985/141" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1985/162" => .uchylony
  | "DU/1985/17" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1985/174" => .obowiazujacy
  | "DU/1985/181" => .uchylony
  | "DU/1985/201" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/50" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1985/66" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1986/108" => .uchylony
  | "DU/1986/112" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1986/225" => .uchylony
  | "DU/1987/124" => .uchylony
  | "DU/1987/127" => .uchylony
  | "DU/1987/128" => .uchylony
  | "DU/1987/165" => .uchylony
  | "DU/1987/18" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1987/181" => .obowiazujacy
  | "DU/1987/19" => .uchylony
  | "DU/1987/26" => .uchylony
  | "DU/1987/77" => .uchylony
  | "DU/1988/1" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/134" => .uchylony
  | "DU/1988/196" => .uchylony
  | "DU/1988/254" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1988/325" => .uchylony
  | "DU/1988/327" => .uchylony
  | "DU/1988/328" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/107" => .obowiazujacy
  | "DU/1989/108" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/139" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/171" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/176" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/181" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/22" => .uchylony
  | "DU/1989/23" => .uchylony
  | "DU/1989/24" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1989/45" => .uchylony
  | "DU/1989/53" => .uchylony
  | "DU/1989/57" => .uchylony
  | "DU/1989/99" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1989/154"⟩, ⟨4, "DU/1974/142"⟩, ⟨12, "DU/1987/180"⟩, ⟨19, "DU/1971/115"⟩, ⟨20, "DU/1985/85"⟩, ⟨20, "DU/1989/190"⟩, ⟨30, "DU/1989/178"⟩, ⟨41, "DU/1971/115"⟩, ⟨41, "DU/1975/234"⟩, ⟨41, "DU/1989/155"⟩, ⟨45, "DU/1961/320"⟩, ⟨47, "DU/1983/173"⟩, ⟨52, "DU/1984/272"⟩, ⟨52, "DU/1987/180"⟩, ⟨57, "DU/1971/115"⟩, ⟨66, "DU/1987/180"⟩, ⟨75, "DU/1989/155"⟩, ⟨76, "DU/1974/142"⟩, ⟨76, "DU/1989/104"⟩, ⟨76, "DU/1989/178"⟩, ⟨81, "DU/1971/115"⟩, ⟨81, "DU/1985/49"⟩, ⟨82, "DU/1972/312"⟩, ⟨82, "DU/1974/142"⟩, ⟨83, "DU/1985/85"⟩, ⟨86, "DU/1985/85"⟩, ⟨88, "DU/1989/178"⟩, ⟨89, "DU/1974/141"⟩, ⟨89, "DU/1982/214"⟩, ⟨89, "DU/1985/85"⟩, ⟨89, "DU/1986/201"⟩, ⟨89, "DU/1989/107"⟩, ⟨96, "DU/1988/132"⟩, ⟨102, "DU/1987/180"⟩, ⟨106, "DU/1984/268"⟩, ⟨107, "DU/1981/58"⟩, ⟨108, "DU/1982/19"⟩, ⟨108, "DU/1982/187"⟩, ⟨108, "DU/1982/214"⟩, ⟨108, "DU/1983/33"⟩, ⟨108, "DU/1988/132"⟩, ⟨117, "DU/1987/181"⟩, ⟨119, "DU/1989/104"⟩, ⟨119, "DU/1989/154"⟩, ⟨127, "DU/1982/230"⟩, ⟨127, "DU/1984/184"⟩, ⟨127, "DU/1987/180"⟩, ⟨128, "DU/1984/268"⟩, ⟨128, "DU/1989/190"⟩, ⟨133, "DU/1984/268"⟩, ⟨134, "DU/1985/174"⟩, ⟨136, "DU/1987/180"⟩, ⟨136, "DU/1988/132"⟩, ⟨139, "DU/1988/132"⟩, ⟨143, "DU/1988/132"⟩, ⟨149, "DU/1989/178"⟩, ⟨152, "DU/1984/268"⟩, ⟨154, "DU/1987/180"⟩, ⟨156, "DU/1985/49"⟩, ⟨157, "DU/1988/132"⟩, ⟨158, "DU/1985/60"⟩, ⟨158, "DU/1988/132"⟩, ⟨161, "DU/1985/91"⟩, ⟨161, "DU/1988/132"⟩, ⟨168, "DU/1989/180"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1947/414"⟩, ⟨0, "DU/1950/170"⟩, ⟨0, "DU/1950/333"⟩, ⟨1, "DU/1948/434"⟩, ⟨1, "DU/1950/327"⟩, ⟨1, "DU/1951/2"⟩, ⟨1, "DU/1955/67"⟩, ⟨4, "DU/1949/494"⟩, ⟨4, "DU/1950/448"⟩, ⟨4, "DU/1971/249"⟩, ⟨4, "DU/1982/54"⟩, ⟨5, "DU/1952/182"⟩, ⟨5, "DU/1960/163"⟩, ⟨5, "DU/1988/324"⟩, ⟨5, "DU/1950/108"⟩, ⟨9, "DU/1951/2"⟩, ⟨9, "DU/1987/19"⟩, ⟨10, "DU/1952/171"⟩, ⟨10, "DU/1954/160"⟩, ⟨10, "DU/1958/338"⟩, ⟨11, "DU/1952/234"⟩, ⟨11, "DU/1975/184"⟩, ⟨12, "DU/1978/12"⟩, ⟨12, "DU/1984/186"⟩, ⟨12, "DU/1988/324"⟩, ⟨13, "DU/1953/144"⟩, ⟨13, "DU/1988/324"⟩, ⟨16, "DU/1955/35"⟩, ⟨16, "DU/1961/42"⟩, ⟨16, "DU/1971/117"⟩, ⟨19, "DU/1956/52"⟩, ⟨19, "DU/1961/160"⟩, ⟨20, "DU/1983/210"⟩, ⟨20, "DU/1985/181"⟩, ⟨20, "DU/1959/70"⟩, ⟨21, "DU/1959/170"⟩, ⟨21, "DU/1974/280"⟩, ⟨27, "DU/1984/149"⟩, ⟨27, "DU/1959/436"⟩, ⟨30, "DU/1970/35"⟩, ⟨30, "DU/1973/89"⟩, ⟨30, "DU/1974/319"⟩, ⟨30, "DU/1960/64"⟩, ⟨34, "DU/1960/303"⟩, ⟨34, "DU/1974/230"⟩, ⟨34, "DU/1988/324"⟩, ⟨38, "DU/1961/42"⟩, ⟨39, "DU/1961/43"⟩, ⟨39, "DU/1983/35"⟩, ⟨39, "DU/1988/324"⟩, ⟨40, "DU/1961/55"⟩, ⟨41, "DU/1961/160"⟩, ⟨41, "DU/1972/114"⟩, ⟨41, "DU/1984/253"⟩, ⟨45, "DU/1975/91"⟩, ⟨45, "DU/1989/175"⟩, ⟨46, "DU/1986/112"⟩, ⟨46, "DU/1961/318"⟩, ⟨47, "DU/1962/48"⟩, ⟨52, "DU/1962/153"⟩, ⟨52, "DU/1988/324"⟩, ⟨53, "DU/1962/173"⟩, ⟨57, "DU/1963/279"⟩, ⟨57, "DU/1974/280"⟩, ⟨58, "DU/1964/51"⟩, ⟨61, "DU/1966/148"⟩, ⟨61, "DU/1972/83"⟩, ⟨66, "DU/1966/150"⟩, ⟨75, "DU/1968/63"⟩, ⟨75, "DU/1984/129"⟩, ⟨76, "DU/1970/134"⟩, ⟨76, "DU/1972/341"⟩, ⟨76, "DU/1974/282"⟩, ⟨76, "DU/1979/97"⟩, ⟨76, "DU/1983/78"⟩, ⟨81, "DU/1970/245"⟩, ⟨82, "DU/1971/118"⟩, ⟨82, "DU/1975/91"⟩, ⟨82, "DU/1982/291"⟩, ⟨83, "DU/1972/342"⟩, ⟨86, "DU/1972/345"⟩, ⟨86, "DU/1983/79"⟩, ⟨86, "DU/1985/181"⟩, ⟨87, "DU/1984/174"⟩, ⟨87, "DU/1974/85"⟩, ⟨88, "DU/1987/165"⟩, ⟨88, "DU/1989/57"⟩, ⟨88, "DU/1989/108"⟩, ⟨88, "DU/1974/84"⟩, ⟨89, "DU/1975/91"⟩, ⟨89, "DU/1981/23"⟩, ⟨89, "DU/1985/162"⟩, ⟨89, "DU/1987/124"⟩, ⟨89, "DU/1988/134"⟩, ⟨93, "DU/1974/230"⟩, ⟨93, "DU/1980/6"⟩, ⟨93, "DU/1983/201"⟩, ⟨93, "DU/1989/139"⟩, ⟨94, "DU/1974/282"⟩, ⟨94, "DU/1979/97"⟩, ⟨94, "DU/1983/78"⟩, ⟨95, "DU/1983/143"⟩, ⟨95, "DU/1985/15"⟩, ⟨95, "DU/1986/202"⟩, ⟨95, "DU/1989/21"⟩, ⟨95, "DU/1974/280"⟩, ⟨96, "DU/1975/106"⟩, ⟨97, "DU/1983/144"⟩, ⟨97, "DU/1975/105"⟩, ⟨100, "DU/1975/230"⟩, ⟨100, "DU/1989/12"⟩, ⟨101, "DU/1977/164"⟩, ⟨102, "DU/1980/6"⟩, ⟨102, "DU/1983/201"⟩, ⟨102, "DU/1989/139"⟩, ⟨106, "DU/1980/111"⟩, ⟨106, "DU/1982/289"⟩, ⟨106, "DU/1985/50"⟩, ⟨106, "DU/1988/325"⟩, ⟨106, "DU/1989/23"⟩, ⟨106, "DU/1989/176"⟩, ⟨107, "DU/1985/50"⟩, ⟨107, "DU/1985/162"⟩, ⟨108, "DU/1989/24"⟩, ⟨116, "DU/1982/58"⟩, ⟨116, "DU/1989/171"⟩, ⟨117, "DU/1987/26"⟩, ⟨117, "DU/1988/134"⟩, ⟨117, "DU/1988/327"⟩, ⟨117, "DU/1989/22"⟩, ⟨117, "DU/1982/51"⟩, ⟨118, "DU/1987/77"⟩, ⟨118, "DU/1989/12"⟩, ⟨118, "DU/1982/55"⟩, ⟨119, "DU/1985/201"⟩, ⟨119, "DU/1987/128"⟩, ⟨119, "DU/1989/24"⟩, ⟨119, "DU/1989/33"⟩, ⟨119, "DU/1989/181"⟩, ⟨119, "DU/1982/113"⟩, ⟨128, "DU/1982/267"⟩, ⟨128, "DU/1986/1"⟩, ⟨131, "DU/1983/32"⟩, ⟨132, "DU/1983/35"⟩, ⟨133, "DU/1983/188"⟩, ⟨133, "DU/1988/254"⟩, ⟨134, "DU/1983/334"⟩, ⟨135, "DU/1988/196"⟩, ⟨135, "DU/1984/25"⟩, ⟨136, "DU/1984/96"⟩, ⟨139, "DU/1984/129"⟩, ⟨139, "DU/1989/24"⟩, ⟨143, "DU/1984/181"⟩, ⟨143, "DU/1988/324"⟩, ⟨143, "DU/1989/33"⟩, ⟨149, "DU/1989/99"⟩, ⟨149, "DU/1984/185"⟩, ⟨152, "DU/1986/225"⟩, ⟨152, "DU/1988/1"⟩, ⟨152, "DU/1989/45"⟩, ⟨152, "DU/1989/53"⟩, ⟨153, "DU/1984/304"⟩, ⟨154, "DU/1985/15"⟩, ⟨154, "DU/1985/66"⟩, ⟨155, "DU/1985/17"⟩, ⟨157, "DU/1985/50"⟩, ⟨162, "DU/1985/141"⟩, ⟨163, "DU/1985/170"⟩, ⟨163, "DU/1987/128"⟩, ⟨163, "DU/1988/328"⟩, ⟨163, "DU/1989/33"⟩, ⟨168, "DU/1985/181"⟩, ⟨175, "DU/1986/108"⟩, ⟨180, "DU/1986/192"⟩, ⟨186, "DU/1987/18"⟩, ⟨186, "DU/1989/57"⟩, ⟨187, "DU/1987/127"⟩, ⟨187, "DU/1989/33"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_192
