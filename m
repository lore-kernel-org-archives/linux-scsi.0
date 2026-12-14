Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278535;
	b=IhPCDZ2FGpo4IP8kmbnS9FaFWbNFcQ9ZpQS9b9wfF330Flb53p7SFSpa18sunYgzO8kX
	 8UPSXU3vShyqnlZZ8RG6GAeRDPbzJ94JtSW9e1biMO7POguREmrGqfRzUixltvICrG+oa
	 wTLQOvsaxy0O6OhT8SYU3Dr381lZaTEdeDWcbulzZDvsjSpuEryEcAkKR2pzfKiBMV8r5
	 0XkbgrkFVpm12AfIeJfNovRzJpFdJmYAlDoizUYMilRQlrrDHHoxwELVyPeMUOWdW5qkm
	 pCbshnE/sor03V0AwUz5D6VV2ekBdgBlxp20IDvFpWnNBFgnxM0gvoOTO1wbQ7A5GZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=wsOa7z7gOlPQIlODs9phZB8yvbhlXGdoO9OLG0A0UDI=;
	b=ciUqrhv779WYdr6moxCsie9yPaBQTDDXXh4s4EG8hnnkpRFI307mC0+gZumQGdhnn/0b
	 VUA4n47XxfhgsLDqv8UHD9uX/NOt7KqXe59wKfhOR/bgFuTJWIG5ymqyScK7VvUQAV/DW
	 Rnx8Kcmq8Awdj6MSoAB1uSdnxGip8LFhJGAxOgQeL+1n8DVsBmcuCdzXzD2Wsf/R1RSud
	 EZOqELioRH4k5s7E0m00Qpea4rS0kqqGbRKWriCxOxip/knw6viDd5FPTakIa40Viqvdb
	 U6IKQgqwlZDVdno99ZLFRZ/BrerpNLqzd6jtoKGkApiRINazPN0AYYnRELW+mPmrUTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FtsDAIDa;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A347F606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 20:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A347F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FtsDAIDa
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so2386879f8f.3
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 12:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797278533; x=1797883333; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wsOa7z7gOlPQIlODs9phZB8yvbhlXGdoO9OLG0A0UDI=;
        b=FtsDAIDa6PwTLQEq1QSRYVtTtJtSjnwYU6pcqJwNKl7QOKkeUhcsLDX4O0MEamgalT
         NKFSBqY2/VaZB9eACy5fIe9PgEeyb8JBfdN31KUFCttcbhqB64XWat4qp4qufqd0ccod
         irsAsKtCj95xyhmRYewutCFteSmlYSoYoa2eFA3Lsz5bCl/Ofk0PrMBT1X3eQlMFbqYX
         yBE2VqOHjo5jFL/XUJCmsmo2mzhY2baXecEfiv5ZIx7lwplCXeNnUJDa81WvsZzctqbZ
         2RTAcn2Lrv2NjwdUwishNWhbsEd8dsD/l6BU8b9YlYs14fdmDQxbZxgH1DXBAtxfYbQb
         aaPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278533; x=1797883333;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wsOa7z7gOlPQIlODs9phZB8yvbhlXGdoO9OLG0A0UDI=;
        b=xItbhBvjxpZffQXmDzmRf7wiBM4/Dc1rAPskEBvTjsplEeg/WSpwFnottXxCyRzK5d
         RN2c2SAJNCHG6CppWnoVFqWbA0vExPvjVIYRv1e6BOndeWLxarKQU2Z+9jnN8baOZIAO
         Sb+1bACqhmuwLTvmCmujf+fkugpum4iJwfMfZAGgFq4Fm7YzQoCeH+4MBzOCqqiCdAP3
         +jsybbHp7W3VVG5ixlBYRRGw9YlIY4pmrVw8REbNFvouGv0nHwv+xL2Ag4ae6yBMel5G
         jkRqQl6QRhB+Gjt2JA9oj+vRxSwFvspe2tGGY3mIV9KH9p7Z8b4n8HfcRiLH2Ms2/WX8
         79RA==
X-Forwarded-Encrypted: i=1; AL+hErHMCDYiC7zHaxjJ0BcvCGbs6s38esLZzcT2rQH+bte20ufH7ZGiWInVLLZ7d+wfvRFO1qZrd4+ucKk9@vger.kernel.org
X-Gm-Message-State: AB4q+uECrNRyePayDeV4+ELogqVssDWszMhwcMXWXJBshqQYgM6mY/0A
	3gtZc47ciMjA4tgT0UHuTZyyYk056c6FLsgP+MfdnvdNriXa5TeVtEX5ZNAur1e3914=
X-Gm-Gg: AZFdTZfTrh3gqeg8Lc/6X+iCfvOm4jkGCF4hktvdp5+6ZMKbswJNoDF0v+iemk/4uBB
	g2McjcmiO3i/482y/eXBPv0hPyvpdmFz8k8uInb8BAXjQV0kAAyZ9hSdb9YqwHW1R36/yzcLWB2
	SgIdB2RzjGn9U73SsNtwqu25fHrMNJMQ5PSfmxX0x2dGHbiRQcCx4kwuzCSxYgcuatihA154i1P
	ZelVI6bRGXqm8+jHsqTVJnm9aBICPNGU+AQyXCyutNMpCrkwpxKHxH3yRj5hlu/Yd2MAbasVU/9
	IZr4gKm3oS1+k1gA90OZQHc2vqz4P1Jtn2i3zivTuCAQbJs1qF32xjXZSPsESGMD13ioYxlkeiQ
	9cW0NGJF7Kmz/3wOv387EdVJF3Ko5gZbfmrRJ4UYJnokZ5H526bU5BwPBtlCNff4TBHDB92eLSX
	j5tBbekTVx/5IHnfKBQmHF8xonucJIYkWi/PUD7XYWhbbBDMlaP1iPnutYAC7Whwu4NRpt9yila
	SwRQO3YpCNDxv6OSbrqQHShLDpiZjhMgqmDCvh2yCmPmoGfik7Rn1H5NuBgrSvK5LJRSf63hFij
	6W5PBmWFWFQEC3CS8/6isRnMJgda6AvMI+gSwVAGikCu2i26DMGqJMDF4QUpcDg5s9Q/lDd9DQa
	unzL2Qn3GWAFsAb2VBQ==
X-Received: by 2002:a5d:5f82:0:b0:4e8:fa8c:7b77 with SMTP id ffacd0b85a97d-4e8fa8c7c75mr288769f8f.17.1797278533000;
        Mon, 14 Dec 2026 12:02:13 -0800 (PST)
Received: from ?IPV6:2001:a61:13d4:e501:6750:69cb:18bf:c623? ([2001:a61:13d4:e501:6750:69cb:18bf:c623])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90382677fsm103728f8f.14.2026.12.14.12.02.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:02:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------jiLErfgQUvtoFOa2G4IHcLus"
Message-ID: <3e2980ac-9920-41df-8868-94fe0b30e99c@suse.com>
Date: Mon, 14 Dec 2026 21:02:11 +0100
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
To: Andrew Hunter <andrew@hunter.camera>, Oliver Neukum <oneukum@suse.com>,
 michal.pecio@gmail.com
Cc: linux-usb@vger.kernel.org, linux-scsi@vger.kernel.org
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
 <0dc5d9a0-8b15-4d5f-8f01-78a71a281fb9@suse.com>
 <CDDAC087-0221-4273-8933-F244829BF8B7@hunter.camera>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CDDAC087-0221-4273-8933-F244829BF8B7@hunter.camera>

This is a multi-part message in MIME format.
--------------jiLErfgQUvtoFOa2G4IHcLus
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10.12.26 19:37, Andrew Hunter wrote:

Hi,

I totally agree with your list.

> Possible mitigations for 11b0:a019:
> - keep non-data commands (TEST UNIT READY) from overlapping queued I/O
>    on this device, if that's feasible as a quirk

I think this would be the ultimate fix, possibly even the default
for UAS

> - IGNORE_UAS

last resort

> - a queue-depth cap of 3, which works around the trigger empirically
>    but is less targeted

I am attaching a patch that should do so. Could you test it?

	Regards
		Oliver

--------------jiLErfgQUvtoFOa2G4IHcLus
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-experimental-patch-limiting-qdepth-to-3.patch"
Content-Disposition: attachment;
 filename="0001-experimental-patch-limiting-qdepth-to-3.patch"
Content-Transfer-Encoding: base64

RnJvbSA0YWNjZTE5MTRiMGVkMTZmOWQxNGM3ODBmYzU0MTg3NThjNTU1NmYyIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBPbGl2ZXIgTmV1a3VtIDxvbmV1a3VtQHN1c2UuY29t
PgpEYXRlOiBNb24sIDE0IERlYyAyMDI2IDIwOjU1OjQ5ICswMTAwClN1YmplY3Q6IFtQQVRD
SF0gZXhwZXJpbWVudGFsIHBhdGNoIGxpbWl0aW5nIHFkZXB0aCB0byAzCgotLS0KIGRyaXZl
cnMvdXNiL3N0b3JhZ2UvdWFzLWRldGVjdC5oIHwgNCArKysrCiBkcml2ZXJzL3VzYi9zdG9y
YWdlL3Vhcy5jICAgICAgICB8IDIgKysKIGluY2x1ZGUvbGludXgvdXNiX3VzdWFsLmggICAg
ICAgIHwgMiArKwogMyBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKykKCmRpZmYgLS1n
aXQgYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy1kZXRlY3QuaCBiL2RyaXZlcnMvdXNiL3N0
b3JhZ2UvdWFzLWRldGVjdC5oCmluZGV4IDUyM2ExN2NmMGEzYy4uNjEwZGMyNWJmZWJkIDEw
MDY0NAotLS0gYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy1kZXRlY3QuaAorKysgYi9kcml2
ZXJzL3VzYi9zdG9yYWdlL3Vhcy1kZXRlY3QuaApAQCAtMTE4LDYgKzExOCwxMCBAQCBzdGF0
aWMgaW50IHVhc191c2VfdWFzX2RyaXZlcihzdHJ1Y3QgdXNiX2ludGVyZmFjZSAqaW50ZiwK
IAkJfQogCX0KIAorCWlmIChsZTE2X3RvX2NwdSh1ZGV2LT5kZXNjcmlwdG9yLmlkVmVuZG9y
KSA9PSAweDExYjAgJiYKKwkJCShsZTE2X3RvX2NwdSh1ZGV2LT5kZXNjcmlwdG9yLmlkUHJv
ZHVjdCkgPT0gMHhhMDE5KSkKKwkJCQlmbGFncyB8PSBVU19GTF9RREVQVEhfMzsKKwogCS8q
IEFsbCBTZWFnYXRlIGRpc2sgZW5jbG9zdXJlcyBoYXZlIGJyb2tlbiBBVEEgcGFzcy10aHJv
dWdoIHN1cHBvcnQgKi8KIAlpZiAobGUxNl90b19jcHUodWRldi0+ZGVzY3JpcHRvci5pZFZl
bmRvcikgPT0gMHgwYmMyKQogCQlmbGFncyB8PSBVU19GTF9OT19BVEFfMVg7CmRpZmYgLS1n
aXQgYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy5jIGIvZHJpdmVycy91c2Ivc3RvcmFnZS91
YXMuYwppbmRleCA4NjU1ZWRiZDY2YjEuLjBkMzQ5YjJjNGRjMCAxMDA2NDQKLS0tIGEvZHJp
dmVycy91c2Ivc3RvcmFnZS91YXMuYworKysgYi9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy5j
CkBAIC0xMDUxLDYgKzEwNTEsOCBAQCBzdGF0aWMgaW50IHVhc19wcm9iZShzdHJ1Y3QgdXNi
X2ludGVyZmFjZSAqaW50ZiwgY29uc3Qgc3RydWN0IHVzYl9kZXZpY2VfaWQgKmlkKQogCSAq
IDEgdGFnIHRvIGF2b2lkIG9mZiBieSBvbmUgZXJyb3JzIGluIHNvbWUgYnJpZGdlIGZpcm13
YXJlcwogCSAqLwogCXNob3N0LT5jYW5fcXVldWUgPSBkZXZpbmZvLT5xZGVwdGggLSAyOwor
CWlmIChkZXZpbmZvLT5mbGFncyAmIFVTX0ZMX1FERVBUSF8zKQorCQlzaG9zdC0+Y2FuX3F1
ZXVlID0gbWluX3QoaW50LCBzaG9zdC0+Y2FuX3F1ZXVlLCAzKTsKIAogCXVzYl9zZXRfaW50
ZmRhdGEoaW50Ziwgc2hvc3QpOwogCXJlc3VsdCA9IHNjc2lfYWRkX2hvc3Qoc2hvc3QsICZp
bnRmLT5kZXYpOwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9saW51eC91c2JfdXN1YWwuaCBiL2lu
Y2x1ZGUvbGludXgvdXNiX3VzdWFsLmgKaW5kZXggNzEyMzYzYzdhMmU4Li4zODIxYjE3YmQ5
ZTQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvbGludXgvdXNiX3VzdWFsLmgKKysrIGIvaW5jbHVk
ZS9saW51eC91c2JfdXN1YWwuaApAQCAtODgsNiArODgsOCBAQAogCQkvKiBDYW5ub3QgaGFu
ZGxlIFdSSVRFX1NBTUUgKi8JCQlcCiAJVVNfRkxBRyhTRU5TRV9BRlRFUl9TWU5DLCAweDgw
MDAwMDAwKQkJCVwKIAkJLyogRG8gUkVRVUVTVF9TRU5TRSBhZnRlciBTWU5DSFJPTklaRV9D
QUNIRSAqLwlcCisJVVNfRkxBRyhRREVQVEhfMywgMHgxMDAwMDAwMDBVTEwpCQkJXAorCQkv
KiBMaW1pdCBxZGVwdGggdG8gYXQgbW9zdCAzICovCQkJXAogCiAjZGVmaW5lIFVTX0ZMQUco
bmFtZSwgdmFsdWUpCVVTX0ZMXyMjbmFtZSA9IHZhbHVlICwKIGVudW0geyBVU19ET19BTExf
RkxBR1MgfTsKLS0gCjIuNTYuMQoK

--------------jiLErfgQUvtoFOa2G4IHcLus--
