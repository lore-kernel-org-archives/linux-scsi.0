Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478183;
	b=SluJ0eAftYKYeNce2b2CS1sw6fNbnm0E8+mPcjvAufPBKfaLV0vozN0eBqTaEx1M3sQA
	 SQEA9RmSU4zgplyTktIFY4Pssrzxvk8O/39SIfCs96B/wv416Z1E+Dy3ugX0tN05THeSc
	 +AigPkFdFFjExu1nYpDYlecwj74o77ewqyfClIbgN5K+H08C0M8fQxjmtHliqwXfbTWbH
	 3gj9JTpTyUcNlSwKIBfUoM/L16yvDJoZybpiVkJ2Y4/JubTRdkRhhaGGjXtkdweaTXLdK
	 aLyWD9KVBxoTvChFMYee9sWia4xZsK2XQWQoq0zPi8cisqhstqO1aODA0SyTGuktJeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=cmG1pB1eesuBpYSbFjPsBfc4b06LU1KH082hHD/mxAk=;
	b=VdBoSfw3Es8tsxHprvdGV6R8bKef5ZBDU01DayCjBWZ7ysm5ujnjemCWx0v3PP5UOTwK
	 e/IBZXwVK1HPmsEC44uEBCF7CpfI+StEnwePYgYIad7ZEfBEdGOFWZkWJBf1FEgBep18e
	 q7mTkTXV2pISJ5+cb3zi3h3l3g5G1Zx9pP2K5dHnzcjX7IcZlQaPEK6y4z/9FcQOQ6dIA
	 Q/+YoHJye4b6k8f746g/mPipCXLP1yWq7b9hHK6VOuQ3pvE9r2drxs3pcn9apSD6JgBpm
	 ZdlCDf92XCGAaahNqHnL3+B3pV98gHoeN+k5faegPBmXpeyl6Hkj//umplRgIv/lfCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OrUcCgMg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030A7606A68B
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 17:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 030A7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OrUcCgMg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef23c94113so3487013f8f.1
        for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 09:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798478181; x=1799082981; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cmG1pB1eesuBpYSbFjPsBfc4b06LU1KH082hHD/mxAk=;
        b=OrUcCgMgJbo2q7yyF3I/Y/MUzzKtejJ7BbWXmDIHjBvmMSqgerz+F0gZIfdF5o/yj3
         hrCRM+b5mjLg/UHfouvbr0zMChyOMv592VNjknKtOqM7FnpnybdTsN1F5P60MjkuOUfF
         /9pjmNeIVxX3Am0tsUmmC5BHp7Ens+JA8ee6vu5tt44ObGTQMtxJWF+Zh/8SVu75zIxR
         8lqdT4Z7MRMpA+2Jj13CUWAE3mv9fM7SSiAdTIg+/DlotgfxWmOJ8IBj1eRtZ2Jd6LTo
         umPfblv4rowZCrtdHEjBPEVIb1jOvO4Z+S7jX/cqD2Z7Z8Q6iA42YEEjFfZMYlt7Y3y8
         7fxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478181; x=1799082981;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cmG1pB1eesuBpYSbFjPsBfc4b06LU1KH082hHD/mxAk=;
        b=sS81Mxk6jTf+gUNXfhx5E9bHOjo1pIN5phIGXpaofdP66IeNI9+2MpsKD5/10hMncz
         3CG2+w21Jxd+BDJm7bjORDnU4ZzDh1MmpZmXZ4e/xcoq62HPbO0xqb6hxOpOC8S7dA5J
         AL/5rQVTHEAhlf3nnFEj6ZdowWyJodkLohpyKqO7OUolX+2ijvI9PPOjs9oM2FvAAGg+
         zcnwPQ6KThUbyqPzjvsuNceGspD6j0TdOq6HQSmkvS82iZOzuAwkfNFhbotZD986HSgM
         NcKVnFcbtFPcc9qFDTYKw3Ya4gYzzZ0Xj2k5cQmqpSkMVQwKuS4ZpmCjWoIO7LHgF3xg
         enYw==
X-Forwarded-Encrypted: i=1; AL+hErGTYzitYU9kUA2v0LBm0rNOslbPBd4d0hFNRr+yQMXU0y4z5na/+MjNk5G50oGb+YpukYRknY0X/ZMC@vger.kernel.org
X-Gm-Message-State: AB4q+uFAi5iH3it4pn02cxy12PUGp3RJmAjxLWsXbQE3ZXzS7XaKneGv
	QFgSm4uw1YySq92WYmsEZ2KKs0Sy7W9JZZhBmKZRVF3fyAJPr44gb3JbQaDTJkKZFa8=
X-Gm-Gg: AZFdTZf381wSzRjWAc4/rP3ZVAs29IeLYDuq6NZZwMQ8GEbgJ6Dt+YvJfK+r7AVEV1/
	YDfRGWFOliWewWTXxl5h+QRTcRkNS8ybbESy1HKfGZ0dB7n3BQIeKHGumAR0hn8kHoUHF3UqOLO
	Q05YgBmKTbLZjz8otlrfGdJM2eCc9sgw/tFMRuAsfj1oO1SdIrGBLigbVRbd3hFr79fA4KyMHhH
	h3s2O1XD8kqyXlFZVEHEXKFA3Hzu+ZyEMXnfIVNXtMeedLF09wbiyw46beu/TirpBovIGGt6WIc
	i3Je12VErimUTq+G2+Ea0sRWTR27kU3BbW6H9udz3wBK414nk0SjRt+j5K7Bx1W74siw9RkzPKa
	DWZDtIvG1Ba4tHB9zSJRa8UHsXzrbkY0GlXjQaZjxxMl62r7pzAQRpOteXe0l+Ymcl9OSADU0nK
	Q9An2SBeec5EXANrkYyYmm6/gJR43s5Eqv86tQwUasMklyiIve5mv1UERcLOctkejINAU4tyo8Q
	Yj/zje4zrGuI0avpsMGtATfkOHA6J+LUbG00K5rJb7D8BNq8cMwInrKBSu9wXZ/mJ1DghBxXjPf
	wGjZyb4+XarRGg/nwI1KKqUu5CAkPX4cxxdfwH/6G2eijzB2uRoLfPfITeIFfZisygO5PpzyVDW
	AFFe7Siwlhv2vbJ4=
X-Received: by 2002:a05:6000:18a7:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eff7a226demr39353097f8f.10.1798478181440;
        Mon, 28 Dec 2026 09:16:21 -0800 (PST)
Received: from ?IPV6:2001:a61:13b3:ff01:4cf6:46e:604a:bac2? ([2001:a61:13b3:ff01:4cf6:46e:604a:bac2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm53627183f8f.24.2026.12.28.09.16.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 09:16:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------q1Y61FxqApycnQ4walRYMD5H"
Message-ID: <5b2059b7-1ddd-413a-a436-034640f25bf2@suse.com>
Date: Mon, 28 Dec 2026 18:16:19 +0100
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
Subject: Re: [usb-storage] [PATCH] usb: storage: Ignore UAS driver for SanDisk
 3.2Gen1 storage device
To: Tom Hu <huxiaoying@kylinos.cn>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Alan Stern <stern@rowland.harvard.edu>
Cc: linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
 Oliver Neukum <oneukum@suse.com>, linux-scsi@vger.kernel.org,
 Hans de Goede <hdegoede@redhat.com>
References: <20261223032408.919843-1-huxiaoying@kylinos.cn>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261223032408.919843-1-huxiaoying@kylinos.cn>

This is a multi-part message in MIME format.
--------------q1Y61FxqApycnQ4walRYMD5H
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23.12.26 04:24, Tom Hu wrote:
> The SanDisk 3.2Gen1 flash drive (0781:55a3) intermittently fails to
> enumerate after a warm reboot when bound to the uas driver. When this
> happens, the device behind the VL817 USB 3.0 hub (2-1.2) times out on
> the xHCI Address Device command and is eventually left unenumerated:
Hi,

thank you for your effort. I am afraid at the time you made
the patch nothing better was available. But in this case the patch
seems to overkill.

Could you test the attached patch?

	Regards
		Oliver

--------------q1Y61FxqApycnQ4walRYMD5H
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-usb-storage-uas-introduce-US_FL_NORETURN.patch"
Content-Disposition: attachment;
 filename="0001-usb-storage-uas-introduce-US_FL_NORETURN.patch"
Content-Transfer-Encoding: base64

RnJvbSBhMTFhOWQ3ZjM4YWQyYmM2NzE3Y2RlODdhNjYwODdkYzliMDA5ZmJhIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBPbGl2ZXIgTmV1a3VtIDxvbmV1a3VtQHN1c2UuY29t
PgpEYXRlOiBNb24sIDI4IERlYyAyMDI2IDE4OjEwOjI3ICswMTAwClN1YmplY3Q6IFtQQVRD
SF0gdXNiOiBzdG9yYWdlOiB1YXM6IGludHJvZHVjZSBVU19GTF9OT1JFVFVSTgoKU29tZSBk
ZXZpY2VzIGRvIG5vdCBwZXJmb3JtIGNvcnJlY3RseSBhZnRlciBiZWluZyByZXR1cm5lZAp0
byB0aGUgcGxhaW4gdXNiLXN0b3JhZ2Ugc2V0dGluZy4KRGlzYmxpbmcgVUFTIGZvciB0aGlz
IHJlYXNvbiBpcyBvdmVya2lsbC4KV2UganVzdCBkb24ndCBnbyBiYWNrIHRvIHN0b3JhZ2Uu
CgpTaWduZWQtb2YtYnk6IE9saXZlciBOZXVrdW0gPG9uZXVrdW1Ac3VzZS5jb20+Ci0tLQog
ZHJpdmVycy91c2Ivc3RvcmFnZS91YXMuYyAgICAgICAgIHwgNCArKysrCiBkcml2ZXJzL3Vz
Yi9zdG9yYWdlL3VudXN1YWxfdWFzLmggfCAyICstCiBpbmNsdWRlL2xpbnV4L3VzYl91c3Vh
bC5oICAgICAgICAgfCAyICsrCiAzIGZpbGVzIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwg
MSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL3N0b3JhZ2UvdWFzLmMg
Yi9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy5jCmluZGV4IDBkMzQ5YjJjNGRjMC4uNWU5N2Yz
NzBhM2ZiIDEwMDY0NAotLS0gYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy5jCisrKyBiL2Ry
aXZlcnMvdXNiL3N0b3JhZ2UvdWFzLmMKQEAgLTEyNTQsOSArMTI1NCwxMyBAQCBzdGF0aWMg
dm9pZCB1YXNfc2h1dGRvd24oc3RydWN0IHVzYl9pbnRlcmZhY2UgKmludGYpCiAJaWYgKHN5
c3RlbV9zdGF0ZSAhPSBTWVNURU1fUkVTVEFSVCkKIAkJcmV0dXJuOwogCisJaWYgKGRldmlu
Zm8tPmZsYWdzICYgVVNfRkxfTk9SRVRVUk4pCisJCWdvdG8gc2tpcDsKKwogCWRldmluZm8t
PnNodXRkb3duID0gMTsKIAl1YXNfZnJlZV9zdHJlYW1zKGRldmluZm8pOwogCXVzYl9zZXRf
aW50ZXJmYWNlKHVkZXYsIGludGYtPmFsdHNldHRpbmdbMF0uZGVzYy5iSW50ZXJmYWNlTnVt
YmVyLCAwKTsKK3NraXA6CiAJdXNiX3Jlc2V0X2RldmljZSh1ZGV2KTsKIH0KIApkaWZmIC0t
Z2l0IGEvZHJpdmVycy91c2Ivc3RvcmFnZS91bnVzdWFsX3Vhcy5oIGIvZHJpdmVycy91c2Iv
c3RvcmFnZS91bnVzdWFsX3Vhcy5oCmluZGV4IGQ2Zjg2ZDVkYjNiZi4uYmQ5NDE0Zjc4YzE1
IDEwMDY0NAotLS0gYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3VudXN1YWxfdWFzLmgKKysrIGIv
ZHJpdmVycy91c2Ivc3RvcmFnZS91bnVzdWFsX3Vhcy5oCkBAIC01Nyw3ICs1Nyw3IEBAIFVO
VVNVQUxfREVWKDB4MDc4MSwgMHg1NWU4LCAweDAwMDAsIDB4OTk5OSwKIAkJIlNhbkRpc2si
LAogCQkiIiwKIAkJVVNCX1NDX0RFVklDRSwgVVNCX1BSX0RFVklDRSwgTlVMTCwKLQkJVVNf
RkxfSUdOT1JFX1VBUyksCisJCVVTX0ZMX05PUkVUVVJOKSwKIAogLyogUmVwb3J0ZWQtYnk6
IEhvbmdsaW5nIFplbmcgPHplbmdob25nbGluZ0BreWxpbm9zLmNuPiAqLwogVU5VU1VBTF9E
RVYoMHgwOTBjLCAweDIwMDAsIDB4MDAwMCwgMHg5OTk5LApkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9saW51eC91c2JfdXN1YWwuaCBiL2luY2x1ZGUvbGludXgvdXNiX3VzdWFsLmgKaW5kZXgg
MzgyMWIxN2JkOWU0Li5iMWM1OTExMjJlOTAgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvbGludXgv
dXNiX3VzdWFsLmgKKysrIGIvaW5jbHVkZS9saW51eC91c2JfdXN1YWwuaApAQCAtOTAsNiAr
OTAsOCBAQAogCQkvKiBEbyBSRVFVRVNUX1NFTlNFIGFmdGVyIFNZTkNIUk9OSVpFX0NBQ0hF
ICovCVwKIAlVU19GTEFHKFFERVBUSF8zLCAweDEwMDAwMDAwMFVMTCkJCQlcCiAJCS8qIExp
bWl0IHFkZXB0aCB0byBhdCBtb3N0IDMgKi8JCQlcCisJVVNfRkxBRyhOT1JFVFVSTiwgMHgy
MDAwMDAwMDBVTEwpCQkJXAorCQkvKiBDYW5ub3QgcmV0dXJuIHRvIHBsYWluIHN0b3JhZ2Ug
Ki8JCVwKIAogI2RlZmluZSBVU19GTEFHKG5hbWUsIHZhbHVlKQlVU19GTF8jI25hbWUgPSB2
YWx1ZSAsCiBlbnVtIHsgVVNfRE9fQUxMX0ZMQUdTIH07Ci0tIAoyLjU2LjEKCg==

--------------q1Y61FxqApycnQ4walRYMD5H--
