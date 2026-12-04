Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427497;
	b=Y0813XcWjQEpnPH/KuS1oxtd0CO8FtLOmUKMQxdMyYudl2NaPZSKySC5lRyTh564Z6Cp
	 3UilU6FTrKbcO2QGbtd8gviDm5mw77iYXHd+B+kaB2O+fHM6rTgFLdRVqlpVttwfTNGO9
	 Z9wAV7WGjisRnkfEJdoYezWW7SNE5BgAQfKJ0gaYMdRlQUNRdT+OW+W8unkoVk7tvpCdU
	 Q/i9J0dd34P6zNpnnQeBDY++mojIiN0t0uzdNHloDEA54XgZkzarJsYXyWxsrxrV46E7U
	 TBEQG8agBiivcELLP+JsChvwfDKW3mdXEfTYdO5Wv031dzYrgJz8s7hlCrrzGjKZqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427497;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:X-QQ-mid;
	bh=EbNP14hksKIgWMvAcqCtXDxNXomCmzNQRnQ4zsPNLkc=;
	b=OFoxP1tO3LCjGqUrSYmuRxg+Urf4dc4yVmc5jFUZW4k64nknQ39zKz9Xc6pUsDJQQqf7
	 9Ng4JHjzjt/HkDlKNcbmSPHc9OfyuHRISn5oG6mgd0bskNtWF7o2Uo6lve0BFkOUINf3K
	 GIFuX1ZrP724AvNmJ5C9fe6DiHvMKivUX+SNc1mEqhTtCU51teiyVJTnF/o1GX93vvzfl
	 P/aQxES283Sa0JZ6lpC42digrB1scSwMDUm1keDlZ1iVgTajG5Lol81+FSZIKH9A3rGO2
	 YtkL/NjNrm6WYcMMbfDwa44icU07OClSV06BW7SOioAQhnrnilb5KTWxkVGv7O1WL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=KQSIdIxx;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC16606A6BE
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 23:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC16606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=KQSIdIxx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796427490;
	bh=EbNP14hksKIgWMvAcqCtXDxNXomCmzNQRnQ4zsPNLkc=;
	h=From:To:Subject:Date;
	b=KQSIdIxx4gJR62O/rUdUEfJEs0g+5c6aj+5/Bb8slCDsfSRn1hLzlQdwwtmb6rxx7
	 vDURj8PgqE0khs9BwcQ/vtT3eRy0QwP0y1+dP+uC3a2WZzCMAEddp9OLbUFCRE3YkP
	 Yz2pmqwvdeQadBL0yD6vayBQ+pRi8cb5d794nSuE=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-XMAILINFO: N+emlvm0gk1XPr+zpLkTHAb0lk1DJAZ1d+bcb770o8lxPUSBl1uh7U0zjCkfql
	 MMIl3uebXG3TIFzZGX0dNPIoW1f+hpu3QDKFFoCGGmRqnDzLhLzAxASOrblHhKDMYPwbKI7MupeEg
	 GfZOdGRXhWcrEd1otYoVUgsyQAy63IWWB3Q76+vOVkIBBswOtcGoawrEC8hsInIofClNVjniQUWaC
	 XJKe8tclcCdlX++0Y5znL5zlOTk8kkfKliIThQcQZOE8VFleqHuetXLiO09Jol04aPhTzhvcO1Xvn
	 mMN5WwEzqB0jWtnLCZe37pg9aF8u6zFp7p7odjSge5uECIRebbaOkoHVPTtrXI3KC5EHajAy/MvBn
	 7qUb6eN1doXeONAtmRh08lwVLGelbRwOjn9LRBJjWZSocGE7G0qBGwA+yj9HSUYfqYZH0fq7SUvVE
	 m+33tSIKToQT9CHSgBjtaotPRA4pQlMDft1Fo0Feb7aNocAF1GNvTCAugpkVwvEAWO+VqI/zwYDQf
	 c0v4waDdjnpAWVDyZjaQS1WjhhId+dlVlumtDKLc3WNx4xkIz2rFbU6dwEwTHTkPE/0G8YPX0Ldrh
	 FXG5rn/x7pUlZILxWXrXO7XWRJe9ZGSr5KvzRqLDfqfB+gh5XpRaRxWi+Bwh5MYXuAvjvzelUROTu
	 7pybV7qmoXfOXJqxLviW++FHM5TuLoixp8tMbFrdH5h2My1PKRYFD72kYq0lkJibnuoS3C7MS7rbx
	 eoD8aP3noJDm6/CzM4Ex9VQYTpObXPjgjysUIy7V7NUcWaVRlUBDS4eNCfATlYr/zioUsxQn6cNZW
	 tRtAcgcVexuVYzjceOC01RMIqzFWz6hY70PLOOqASGFVch0sQKjd5PX1TnJqcQojaL9a159q7memk
	 9ZjLK2ANR4vfLPkNPaQuQOZq38h6fPoyGoshXAw8lEbVZH/yn/WgGSee+7Nxb9xTrloQMfb57AjId
	 lc1DD5zLHkK0tu/ikW2TarkrhgAidONSguKL0fYmhtGnmmM8T01pv47W1BfQK8McFus/NBfv7N6fb
	 8Usf6NAm9eiu3FVGtB3ygRSmMdkBybtT42bPk611jM8uqGdc=
From: "=?utf-8?B?Sm9ybg==?=" <x83669755@foxmail.com>
To: "=?utf-8?B?bGludXgtc2NzaQ==?=" <linux-scsi@vger.kernel.org>
Subject: 5.10 SMR disk: REPORT ZONES fails, capacity drops to 0 then recovers, two sd_print_capacity prints from same error handling thread
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Sat, 5 Dec 2026 07:38:09 +0800
X-Priority: 3
Message-ID: <tencent_5CD9DDF9734B491DE5A802C8D5B9960A220A@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
X-QQ-mid: xmseua11-0t1796427489tb6gcjxsz

U3ViamVjdDogNS4xMCBTTVIgZGlzazogUkVQT1JUIFpPTkVTIGZhaWxzLCBjYXBhY2l0eSBk
cm9wcyB0byAwIHRoZW4gcmVjb3ZlcnMsIHR3byBzZF9wcmludF9jYXBhY2l0eSBwcmludHMg
ZnJvbSBzYW1lIGVycm9yIGhhbmRsaW5nIHRocmVhZAoKVG86IGxpbnV4LXNjc2lAdmdlci5r
ZXJuZWwub3JnCkNjOiBEYW1pZW4gTGUgTW9hbCA8ZGFtaWVuLmxlbW9hbEBvcGVuc291cmNl
LndkYy5jb20+CgpIaSwKCkknbSBkZWJ1Z2dpbmcgYW4gU01SIGRpc2sgaXNzdWUgb24gNS4x
MC55IGFuZCBuZWVkIGhlbHAgY29uZmlybWluZyB3aGF0IHRyaWdnZXJzIGEgc2Vjb25kIGBz
ZF9yZXZhbGlkYXRlX2Rpc2soKWAgZXhlY3V0aW9uLiBObyBkZXYgYm9hcmQgYXZhaWxhYmxl
IG5vdywgc28gSSBjYW4ndCBjYXB0dXJlIGEgc3RhY2sgdHJhY2UuCgpTZXR1cAotIFN0YW5k
YXJkIEFIQ0kgY29udHJvbGxlciwgaG9zdC1tYW5hZ2VkIFNNUiBkaXNrICg1MTItYnl0ZSBs
b2dpY2FsIC8gNDA5Ni1ieXRlIHBoeXNpY2FsIGJsb2NrcykKLSBLZXJuZWwgNS4xMC55CgpP
YnNlcnZlZAoxLiBgUkVQT1JUIFpPTkVTIHN0YXJ0IGxiYSAwYCBmYWlscy4KMi4gYGJsa19y
ZXZhbGlkYXRlX2Rpc2tfem9uZXMoKWAgZmFpbHMgaW4gYHNkX3piY19yZXZhbGlkYXRlX3pv
bmVzKClgLCB3aGljaCBzZXRzIGBzZGtwLT5jYXBhY2l0eSA9IDBgLgozLiBgc2RfcHJpbnRf
Y2FwYWNpdHkoKWAgcHJpbnRzIHR3aWNlIGZyb20gdGhlIHNhbWUga2VybmVsIHRocmVhZDoK
wqAgwqAtIGZpcnN0IHByaW50IHNob3dzIGNhcGFjaXR5IGRyb3BwaW5nIHRvIDAsCsKgIMKg
LSBzZWNvbmQgcHJpbnQgc2hvd3MgY2FwYWNpdHkgcmVjb3ZlcmluZyB0byBub3JtYWwgYW5k
IGluY2x1ZGVzIGA0MDk2LWJ5dGUgcGh5c2ljYWwgYmxvY2tzYC4KwqAgwqBCbG9jayBsYXll
ciBhbHNvIGxvZ3MgYGRldGVjdGVkIGNhcGFjaXR5IGNoYW5nZSBmcm9tIDxub3JtYWw+IHRv
IDBgIHRoZW4gYGZyb20gMCB0byA8bm9ybWFsPmAuCjQuIEFub3RoZXIgdGhyZWFkIGxvZ3Mg
YGFjY2VzcyBiZXlvbmQgZW5kIG9mIGRldmljZWAgd2hpbGUgY2FwYWNpdHkgd2FzIDAuCjUu
IEkgYmVsaWV2ZSBgc2NzaV9lcnJvcl9oYW5kbGVyYCB3YXMgd29rZW4gb25seSBvbmNlLgoK
Q29uZmlybWVkIGZyb20gc291cmNlCi0gYHNjc2lfZXJyb3JfaGFuZGxlcmAgLyBgc2NzaV9y
ZXN0YXJ0X29wZXJhdGlvbnMoKWAgZG9uJ3QgY2FsbCBgc2RfcmV2YWxpZGF0ZV9kaXNrKClg
OyBuZWl0aGVyIGRvZXMgYHNkX2VoX2FjdGlvbigpYC4KLSBgYTNkOGEyNTczNjg3YCBwdXRz
IGBzZF96YmNfcmV2YWxpZGF0ZV96b25lcygpYCBhdCB0aGUgZW5kIG9mIGBzZF9yZXZhbGlk
YXRlX2Rpc2soKWAgc28gYSBzZWNvbmQgcnVuIGdpdmVzIHpvbmVzIHJldmFsaWRhdGlvbiBh
bm90aGVyIGNoYW5jZSwgYnV0IGRvZXNuJ3Qgc3BlY2lmeSB3aGF0IHRyaWdnZXJzIHRoYXQg
c2Vjb25kIHJ1bi4KLSBLbm93biBjYWxsZXJzOiBgc2RfcHJvYmVfYXN5bmNgLCBgc2Rfb3Bl
bmAgKHZpYSBgc2RfbmVlZF9yZXZhbGlkYXRlYCksIGBzZF9yZXNjYW5gLCBgQkxLUlJQQVJU
YC4gTm9uZSBvYnZpb3VzbHkgbWF0Y2hlcyAiZGV2aWNlIGFscmVhZHkgb3Blbiwgd3JpdGUg
ZXJyb3IgaW4gRUggdGhyZWFkIGNvbnRleHQiLgoKUXVlc3Rpb24KV2hhdCBpcyB0aGUgZXhw
ZWN0ZWQgdHJpZ2dlciBmb3IgdGhlIHNlY29uZCBgc2RfcmV2YWxpZGF0ZV9kaXNrKClgIGhl
cmU/IElzIGl0IGZyb20gYHNjc2lfZWhfZmx1c2hfZG9uZV9xKClgIHJlcXVldWUsIGEgYmxv
Y2stbGF5ZXIgcmV2YWxpZGF0ZSBvbiBjYXBhY2l0eSBjaGFuZ2UsIGEgdWRldiByZXNjYW4g
YWZ0ZXIgYEtPQkpfQ0hBTkdFYCwgb3IgZWxzZXdoZXJlPyBBbnkgcG9pbnRlciB0byB0aGUg
ZXhhY3QgY2FsbGVyIHdvdWxkIGhlbHAuCgpUaGFua3MsCkpvcm4=

