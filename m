Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682746;
	b=gwz/G2hcf0gYIUEJkMcEL89RCVkCrH7plm9IwQ67g5preY4kIb6a4NCquIblSO4n434e
	 9OfV8O4OWt78eNkGhNxjRlKwC1/Xni5ZPUI33s/EKDakqpm/uWyOScpyK3mYvV5n5CvCm
	 Ze7vN4bkLpks5sPuT3ZwPwDqvk8doumbJvbwg2Lqzek3dvm6+48bJ9zTFE6otOiRaGYS4
	 8GFyfh+NyieKUMApFwNwhIxyGdTPfCSgYXU17naha372Kq1onuMqfBBQczwg93Dd19jux
	 i6bes/9dwLBWVxH2eKw0vXs1pqzn+2rm1SiEtaggVfyAPyP9j7fHyjOvlUGt8qHG3BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682746;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=oXuGWM0Rm0ZSexw7r/wgJgUL+Smdb4Wi1yGBiW7cqw4=;
	b=JbU36OYgx04fb+kIcNT3tHKKSe4qKCurRdmOy0M8Ka7ycWKO84H/utLxcTbsOqyK6Lif
	 /n0UbnxiZ+35PN0y22jyLGv+r0C19jBtisaECH/vbVODKFMkSYWEd1/lQdm/3XwP84F5Y
	 CBgBlsYAAn+h1BebpRNy3TD/x4V0s+YloxdCAW40z6zGhd9T84Kqy26s4Q5fMLLPhsNbU
	 XuVH8AA/fui68BIt2eSmRRVebCrf4wqn98MNWyLbNEmYfLTcXHlLW4nvcCtFkZA9SrtEf
	 MFFwBOvm1PkqFbJbMIXGo6SJ8bxoTCkm3lbXhPZ+4TOhbn6xdM1nLOyz5/71U9julbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iokpp.de;
	spf=none smtp.mailfrom=iokpp.de;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=b0d6lSPg;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=a9Km3tdh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DDB606A31D;
	Mon,  7 Dec 2026 22:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iokpp.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=iokpp.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=b0d6lSPg;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=a9Km3tdh
ARC-Seal: i=1; a=rsa-sha256; t=1796682713; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=rLuFO2HvzeGUsjQ2G/+Ew07xAKZEvJvlnU3u4UMpSIAhuXiIvLS+d5yyQOkaAhnZGZ
    WCtxTUFDgq0xIh7Kwrbj3s7/lGtx0xOoqwYkq4236Tbz8BadQ2+zw2iRBO8hz/OlmUQy
    636kR6nEWiyZJ7aeZ2Xp69WlSx70Wo7ViLMkaTYn9UEB/EN3nlawyR8sqR9kQMr2iwJr
    A4jnX7j0Z8OgQwhEUnxwC5Dv7Lsaffx3KvThGYlEe+ioBAJZtEeHM0Ic5rJn0jz+bV8P
    iuxlVmDWBW+wDU0ec+PDiNUG8g8ksR+fuUWIrmnrzciVD045DOuJTb2r8Qf6B4h/9R+V
    bV/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796682713;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=oXuGWM0Rm0ZSexw7r/wgJgUL+Smdb4Wi1yGBiW7cqw4=;
    b=aiWxic7S+dmOeLghLtCEX1rkX2qVfyEbFeJS4Fj8XZ6zsgLaD+dm0qUXESYxHnGB90
    MCTG9IkgUMxeabr7uOoMGvv/Sx/TNMHgTJFQb7q3IzWtEkrjIiEESS/MrRXGVthKGnWy
    OzHG+gAuVMXjcyi7E/ZEh6/9kbONC1aEtO7Ej+NbK+UonKx99vVg3eFUzJGpeGk1FAj3
    MEZcKaQNl28DnB37EG0O+fCVjVU06Wfb2yYZhlW3Z1rgztQ96Q9qRi/caaniuJ5HyOAY
    3KkghVfag5pyqhf4WV2L8E/To99q/tSmBigMCQEaXvljOdZmGQANSmbn3463cqSoi47B
    Z9Kg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796682713;
    s=strato-dkim-0002; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=oXuGWM0Rm0ZSexw7r/wgJgUL+Smdb4Wi1yGBiW7cqw4=;
    b=b0d6lSPgk2aqT1y7/8DKAtQ3g/TTjo9KOmUIzJRRk44yLUflB9eWKfeyrNpY6aSi+h
    1YzSfUjuGM7xSD4PUhTcrQW9A0nyhG9/Cd0Get7GXhmJXrRLLeWjWrr4iaUXTAVCbpNx
    5GB2RPCoy3lLwBCxRBm8VdyMV9BSPtFyRw5vW2zjp1LIbWWmlxAbXBCqZVkmycECAlaQ
    OJJVL0t9/ZP/i1uRH6ELuQ0tBy4XrlDLFijqcXfbZLPszjzYHjV8kzVoasF1m9cXMG4E
    H+NmOh9vpeOynS9nK/NpYz1UsniImW/WNx7smSBdU2/eod6aCegEDl341ShhoVcmjCaC
    kXxw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796682713;
    s=strato-dkim-0003; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=oXuGWM0Rm0ZSexw7r/wgJgUL+Smdb4Wi1yGBiW7cqw4=;
    b=a9Km3tdhClG94AnEYBVXFw3Y48aLybx5xALCp28UlEEVLUhbQJuVSvAPEaECzuS/Ae
    RTWiqRSmgBTQZZA5B+AA==
X-RZG-AUTH: ":LmkFe0i9dN8c2t4QQyGBB/NDXvjDB6pBSe9tgBDSDt0V0zNriHg+YfT0rGaTpIu+qOOHzSpF788TLKi6ad1ylsugSEqBqKw="
Received: from p200300c5872329e6326c119b3fd629b0.dip0.t-ipconnect.de
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id z831ad2B7MVqRdi
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 23:31:52 +0100 (CET)
Message-ID: <e8aa089030931b5678cbae3790b19db603c12a04.camel@iokpp.de>
Subject: Re: [PATCH 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
From: Bean Huo <beanhuo@iokpp.de>
To: Po-Wen Kao <powenkao@google.com>, linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang
 <huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, Bart Van
 Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Stanley Jhu
 <stanleyjhu@google.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
 <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, Peter Wang
 <peter.wang@mediatek.com>,  linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 23:31:52 +0100
In-Reply-To: <20261204114249.2115343-3-powenkao@google.com>
References: <20261204114249.2115343-1-powenkao@google.com>
	 <20261204114249.2115343-3-powenkao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
User-Agent: Evolution 3.44.4-0ubuntu2.1 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE5OjQyICswODAwLCBQby1XZW4gS2FvIHdyb3RlOgo+ICsK
PiArc3RhdGljIHZvaWQgdWZzaGNkX2ZpbmFsaXplX3R4X2VxdHJfZm9tKHN0cnVjdCB0eF9lcXRy
X2l0ZXIgKml0ZXIsCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGNvbnN0IHN0cnVjdCB0eF9lcXRy
X2ZvbV9hY2N1bSAqYWNjdW0sCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGludCBudW1fbGFuZXMs
IHVuc2lnbmVkIGludAo+IG1lYXNfbG9vcHMpCj4gK3sKPiArwqDCoMKgwqDCoMKgwqBpbnQgbGFu
ZTsKPiArCj4gK8KgwqDCoMKgwqDCoMKgaWYgKCFpdGVyLT5pc191cGRhdGVkKQo+ICvCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqByZXR1cm47Cj4gKwo+ICvCoMKgwqDCoMKgwqDCoGZvciAo
bGFuZSA9IDA7IGxhbmUgPCBudW1fbGFuZXM7IGxhbmUrKykgewo+ICvCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAvKgo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKiBSZXNv
bHZlIDUwLzUwIHRpZXMgdG8gcHJlLWNvZGluZyBlbmFibGVkIHRvIGJldHRlciBwcm90ZWN0Cj4g
K8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAqIG1hcmdpbmFsIGxpbmtzIGFnYWluc3Qg
REZFIGJ1cnN0LWVycm9yIHByb3BhZ2F0aW9uLiBUaWVzCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCAqIGNhbm5vdCBvY2N1ciB3aGVuIG1lYXNfbG9vcHMgaXMgb2RkLgo+ICvCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKi8KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgYm9vbCBwcmVjb2RlX2VuID0gYWNjdW0tPnByZWNvZGVfY250W2xhbmVdICogMiA+PSBt
ZWFzX2xvb3BzOwoKClVGU0hDSSA1LjAgKEpFU0QyMjNHKSBzZWN0aW9uIDcuNiwgc3RlcCA4IHNh
eXM6CgoiQ2hlY2sgVUZTIEhvc3QgUlhfRk9NWzddIGZvciBlYWNoIGFjdGl2ZSBsYW5lOyBvbmx5
IGZvciB0aGUgbGFuZXMgb24gd2hpY2ggVUZTCkhvc3QgbmVlZHMgdG8gZW5hYmxlIFByZS1Db2Rp
bmcgKFJYX0ZPTVs3XSBpcyBzZXQpLCBIb3N0IFNvZnR3YXJlIHNob3VsZCBzZXQKUHJlQ29kZUVu
IGZvciBSWCBpbiBVRlMgSG9zdCBQQV9QcmVDb2RlRW4gYXR0cmlidXRlIGFuZCBQcmVDb2RlRW4g
Zm9yIFRYIGluIFVGUwpEZXZpY2UgUEFfUHJlQ29kZUVuIGF0dHJpYnV0ZS4iCgpTbyB3aGVuIFJY
X0ZPTVs3XSBpcyBzZXQsIHRoZSByZWNlaXZlciBuZWVkcyBwcmUtY29kaW5nLgoKd2l0aCB0aGlz
IHBhdGNoLCBwcmUtY29kaW5nIGlzIGVuYWJsZWQgb25seSBpZiBSWF9GT01bN10gaXMgc2V0IGlu
IGF0IGxlYXN0IGhhbGYKb2YgdGhlIHJ1bnMuIEZvciBleGFtcGxlLCB3aXRoIDUgcnVucywgaWYg
UlhfRk9NWzddIGlzIHNldCBpbiAyIHJ1bnMsIHByZS1jb2RpbmcKaXMgbm90IGVuYWJsZWQuIEJ1
dCBpbiB0aG9zZSAyIHJ1bnMsIHRoZSByZWNlaXZlciBzYWlkIGl0IG5lZWRzIHByZS1jb2Rpbmcu
CgpzaG91bGQgUHJlLUNvZGluZyBiZSBlbmFibGVkIGlmIFJYX0ZPTVs3XSBpcyBzZXQgaW4gYW55
IHJ1bj8KCgo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqB1OCBhdmdfZm9tID0gKHU4
KShhY2N1bS0+Zm9tX3N1bVtsYW5lXSAvIG1lYXNfbG9vcHMpOwo+ICsKPiArwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgaXRlci0+Zm9tW2xhbmVdID0gKGF2Z19mb20gJiBSWF9GT01fVkFM
VUVfTUFTSykgfAoKdGhpcyBtYXNrIGlzIG5vdCBuZWVkZWQuIHVmc2hjZF9hY2N1bXVsYXRlX3R4
X2VxdHJfZm9tKCkgYWxyZWFkeSBtYXNrcyBlYWNoCnZhbHVlIHdpdGggUlhfRk9NX1ZBTFVFX01B
U0ssIHNvIGVhY2ggdmFsdWUgaXMgMC4uMTI3LCBhbmQgdGhlbiB0aGFuIGF2ZXJhZ2Ugb2YKdGhl
c2UgdmFsdWVzIGlzIGFsc28gMH4xMjcuIHJpZ2h0PyAgVGhpcyBjb3VsZCBiZToKCglpdGVyLT5m
b21bbGFuZV0gPSBhdmdfZm9tIHwgKHByZWNvZGVfZW4gPyBSWF9GT01fUFJFQ09ESU5HX0VOX0JJ
VCA6IDApOwoKCgoKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAocHJlY29kZV9lbiA/IFJYX0ZPTV9QUkVDT0RJTkdfRU5f
QklUIDogMCk7Cj4gK8KgwqDCoMKgwqDCoMKgfQo+ICt9Cj4gKwoKCktpbmQgcmVnYXJkcywgCkJl
YW4K

