Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798777092;
	b=gdC9i5kbTgtehrNMqbC5Ky3o8eryty+nqkgipGTuMT2FdNogNU7KBX7Wx3fWWAku5qG6
	 0jt+D3RLvIOyKHWbcgUkyZRZHQV6xUw3cWcAFt832fvWMdpg0AEyP03yhRe54Af72CXzc
	 7h+O31cnKwbsqMUdd6mcfo9SHyT7Ghjm5AfIwZ7yNiwPZUjJ0b2FC8JNj7F0P+eDTXxN6
	 l+b5Rsadbsms/vgqVsytV1Q6XZ2McqqlqDVZ654bw8MNzmVT7aUxY8udi5EJ9utYlH1jz
	 fA/CH6vqNNT7Xk2J5OTSceLB+IlfjLlCrUz3c2UTBhL0ij66XpZf7JbBNrHQcaLI2dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:MIME-Version:
	 X-Received:Received:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=LTz9ZBtFCR1j4f2s70ljyFIRoYgsyRucNivGskBxHtg=;
	b=vqEIFIhRapq08UC/rk1n9BhNbXKMtAOAI0q00qCtnF1DQ0O1A4MFwhk7nzz8+D5JLG0C
	 J9Xp/vI7dMTDI3UMI1AMNl6p2yxdBkpOViceyHIuwEetlgBF8gKM+ez8jPM58icE23qol
	 XoAYN5mCR4D0NyXON70wNItgLu/Xt6sbvXifVIV70199XvIP2EyZLv8XcXBxc3FFlt4C6
	 G+a4Tqzy94D7YZ+VJzlnaKe70F8aZI/VJbcNAFP7ZHIXlKTaum00ZzJB6iBUwgVv8C9DK
	 MJ7wYset/8vpkS/nhjZ6AgkVldqioRinYOVpBeLi2enLn3S3OmHcwJGv1+BFxPqLdRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHiOTbNT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6CC606A31F
	for <linux-scsi@vger.kernel.org>; Fri,  1 Jan 2027 04:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHiOTbNT
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68253fd6136so3067128d50.1
        for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 20:18:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798777091; cv=none;
        d=google.com; s=arc-20260327;
        b=bKkWjf0ucZf5VyNIK2w4eS9HSr1z6ObnHRRhQNJeGuJC5v9ECDdbgJZbkCSD/VIlZR
         n2BW1jZgfw54x5SDXFMxynBl8xLBm9NCrSzvhZN3kBi5XEhd7cSoIuPKBN4vLuNH5VRt
         bN8BcGjY/oKp31crf0OxPlUvGIv5KNz5yAQk8nZBpHt5Cae3bydxF6B4X+njm4e+vNa6
         oLmNPgg4BstecIVaM2OP3DYSgJn/Fu07ZiCmLZdu720WFb6ip2dWVCI+QHU46nM2/hKu
         n49y7QZfRsXf6624l64+rQxmdKlcyDQIihNCuEpnjjYzcdFPJ68MZsurMSJH592ilu3X
         KuSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=LTz9ZBtFCR1j4f2s70ljyFIRoYgsyRucNivGskBxHtg=;
        fh=SiC3cYonOMm2BeBHYAJTjPJn4SwYrc4+QwGLQFENrxQ=;
        b=pE0GchzT7pLd6sVhJoCoWQUJDxWuYN/6XzcV5vydwL3zTSm/IFjMAxAjeSlYPxlAnS
         hMHzaFm13tRmMG/5wWLCOqCE4sLQaP1+lax7RK7HeGvAVhukl+krrLbZ8+Fq4pQpoaPj
         viC37lYI78+LTkH2mYAcYJo2iO4xoyyUew51sY0278XzXFeSoXC8MBzWrKh27UeBhQ0n
         6G8GjIrcAKklEOFBvtJMk9MUe2muVBsVKd913TixZAsqL1FemNzdWcscjyjjJVHWwg2G
         GcO1qDzAZ9voAOlNDkGThCBWhwHY3hTHfW9pTzfULEjuMiTVARr+2Zkh0D3l6opQx1dv
         QJeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798777091; x=1799381891; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LTz9ZBtFCR1j4f2s70ljyFIRoYgsyRucNivGskBxHtg=;
        b=KHiOTbNTKDURfEAVH38XoF/f2/B/zzyX10eECtWDg/tfRvJrfgxem+9f2O+ZM07pm6
         tFsjBO3wrUzBXpO+HC5dNPIr2dda82PSKT/b/HuvF5VET85kesBG5VZp9jlLtATy3NkE
         MCcIDIDteDNq2kobc3+EvsCYfrHwVmFRNUKmNaQ1QhILc0miAaHVJGAEAJilHoWdudwI
         UDv3hqNTJV+1h13sUL0uuP2QlYhXWfHkT/jU57vPR3Ch8vP9WLeKgtgy9THVAbcgGvyK
         qLba/JSMA9whrKiKvKhoM5ancnLgV8hCGFM6M5uPnJpy9HrYvOivj4EgPK2b43E13zOT
         +AeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777091; x=1799381891;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LTz9ZBtFCR1j4f2s70ljyFIRoYgsyRucNivGskBxHtg=;
        b=dTcNcf4wh86461Lpz2TJD5rQ7Pe21gtGXgWkCgkfSUv2Nbm8WrTTMSLCrHZI+mYwoe
         2CtzLrHl9L81W+4casXZUXKoxT4VzPhB+v0TEY0YWWR9zyAUqplGE5fS6Q0Pdt2T5+3R
         cCiYcyQUHFTZtjeCHpdZqLHEufTNYEG5BjL/eiGx5dca1vRNCkoG7CyB7tdxUzWCDs0H
         g+8bpCJIoNCZe3z6jXnp8ns3nJaG0mFqrT9qcZ6kWQj1KxuRlUene5sDyWLP0sFNOIsz
         eMvh4HMrjb428wopurHofpVi+uioB+5EbXzmQHpgnmPMJH6GoezR8ivpi8xCaB7l+Hcn
         M5kg==
X-Forwarded-Encrypted: i=1; AL+hErFGyyn/DYZJ+Pg6XTFgpKIu8Xbxo0reMEezOvYkJQ/wv7aJBpSOechUYQh4FF3KiSdp0idtB9fF0uzq@vger.kernel.org
X-Gm-Message-State: AB4q+uGjFPwVr7d/ijvj/+CkpQiTkYK4yqdtUYYZYr6FNR3SAj7C3G63
	UJNHd8zgQwT5u0vgM53WmWpT0hVcwYPh34C9VnN5Uo0o2R3cUhYPEwqiXgr2/QZKZrdiT8mab92
	2AEQ2R1tWdWAJjQbVWaSnSQSdtuyMN8CFLVd7RRM=
X-Gm-Gg: AZFdTZcRKar6qy80+KZ2FL/bwhuDWLK9UyImznHKQzSniKfqFBczKj2bzGQe7OH9jnY
	Br1kbkubYiL3V4jWN/QXgLPfQqcRUAR9BEOpTMxMDQeFKwNeHTLT+jDAixnhbe26IScpnZG+tKG
	TtcCoHd6yd8yr9uNUy04NboG/+rFP4m9/cEwRCfwDEHeg8CdScPPWuVEAWt0zOUW072xhmWmJ7x
	va6wKsG4y2juhm7gVvMeCD9ipWMTjVilO4lFHP6CzTcmZUAVUt75Xl104mIobxLcGyVMhax/Qy5
	8QeyBzFQflo9l5Iv1J4zfSepMob+VaoZVGVesgsf3cxyzv0s1TwL6f82orjQh94m/a8Ru/irBZ+
	27JogmZM1ChKHZtmPawS5+niy1P7Kid7Pwu7Dg2j6w/Ehdbis1RiBiR0f4g2sRUOcbFFTi7LyB6
	dJBlLUFKBr1Yl1Br0TicpCTMNR53t0UyZ4LtXuB4s=
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:690e:130b:b0:682:5874:1540 with SMTP id
 956f58d0204a3-68258741a4cmr3397214d50.108.1798777090840; Thu, 31 Dec 2026
 20:18:10 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 20:18:09 -0800
From: David Fisk <lord.xidious@gmail.com>
Date: Thu, 31 Dec 2026 20:18:09 -0800
X-Gm-Features: Aa3M54oSZ_1IIgytw1_E_Gb1R3jX58aWbGTVWsITyu8te5x1MI5CDwZ83ma7G4Y
Message-ID: <CAJiLh+2vnTBMm-rfOGLqbPKFU3khe1zahDUdRP_ErfcbqqMw6A@mail.gmail.com>
Subject: Out-of-bounds stack write in cache_type_store() via a crafted MODE
 SENSE response
To: mkp@kernel.org
Cc: James.Bottomley@hansenpartnership.com, linux-scsi@vger.kernel.org
Content-Type: multipart/mixed; boundary="00000000000087dbd60663fa6d29"

--00000000000087dbd60663fa6d29
Content-Type: text/plain; charset="UTF-8"

Hello Martin,

I found an out-of-bounds stack write in cache_type_store(), the sysfs
handler that lets you read and set a disk's cache_type attribute, and
wanted to report it, with a fix attached.

This function keeps a small, fixed-size buffer on the stack and sends
a MODE SENSE command to the device to read the current caching page
before modifying and writing it back. It then computes an offset into
that stack buffer by adding together two values from the response
header, one of which is a field the device reports itself and which is
never checked against the size of the buffer. A device that reports a
large enough value there makes the computed offset land outside the
stack buffer, and the two writes that modify flag bits at that offset
have no bounds check at all, so they write outside the buffer's
bounds.

There is a length calculation a few lines above those writes that
looks like it might be protecting this, but it only bounds a value
used later for the command that writes the modified page back to the
device. It does not touch the offset used for the writes themselves,
so it offers no protection here.

This does not need unusual hardware to trigger, just a device that
returns a non-conformant or malicious response to an ordinary MODE
SENSE request when the cache_type attribute is written, which is
something any process with permission to write that sysfs attribute
does routinely, for example through hdparm or sdparm.

I did not have the real hardware to test this against, so I pulled the
relevant header-parsing logic and the function's own logic out into a
small standalone program, changed nothing about how either works, and
fed it a crafted response with a large value in that field. Running
that under AddressSanitizer gives a clean, reproducible
stack-buffer-overflow, both a read and a write, at the exact offset
the real code computes. A normal, well-formed response with that field
left small parses correctly and does not crash, so this isn't a fluke
of the test setup. That harness and its output are attached.

The fix is a small patch, attached, that rejects the response and
returns early if the computed offset plus the bytes the two writes
actually touch would exceed the size of the buffer, before the offset
is ever used. It applies cleanly against the current tree, and I built
the file afterward with no new warnings.

Happy to answer any questions or provide more detail if it would help.

Thank you,
David Fisk

--00000000000087dbd60663fa6d29
Content-Type: text/plain; charset="US-ASCII"; 
	name="0001-scsi-sd-bound-the-cache-type-store-mode-page-offset.patch"
Content-Disposition: attachment; 
	filename="0001-scsi-sd-bound-the-cache-type-store-mode-page-offset.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: 6e400419947712aa_0.1

RnJvbTogRGF2aWQgRmlzayA8bG9yZC54aWRpb3VzQGdtYWlsLmNvbT4KU3ViamVjdDogW1BBVENI
XSBzY3NpOiBzZDogYm91bmQgdGhlIGNhY2hlX3R5cGVfc3RvcmUgbW9kZSBwYWdlIG9mZnNldAoK
Y2FjaGVfdHlwZV9zdG9yZSgpIGlzc3VlcyBhIE1PREUgU0VOU0UoNikgaW50byBhIGZpeGVkIDY0
LWJ5dGUgc3RhY2sKYnVmZmVyIGFuZCB0aGVuIGNvbXB1dGVzCgoJYnVmZmVyX2RhdGEgPSBidWZm
ZXIgKyBkYXRhLmhlYWRlcl9sZW5ndGggKwoJCWRhdGEuYmxvY2tfZGVzY3JpcHRvcl9sZW5ndGg7
CgpiZWZvcmUgd3JpdGluZyBidWZmZXJfZGF0YVswXSBhbmQgYnVmZmVyX2RhdGFbMl0uIEZvciBN
T0RFIFNFTlNFKDYpLApkYXRhLmhlYWRlcl9sZW5ndGggaXMgdGhlIGZpeGVkIHZhbHVlIDQsIGJ1
dCBkYXRhLmJsb2NrX2Rlc2NyaXB0b3JfbGVuZ3RoCmlzIGEgYnl0ZSB0YWtlbiBkaXJlY3RseSBm
cm9tIHRoZSBkZXZpY2UncyByZXNwb25zZSB3aXRoIG5vIHZhbGlkYXRpb24KYWdhaW5zdCB0aGUg
YnVmZmVyIHNpemUuIEEgZGV2aWNlIHRoYXQgcmVwb3J0cyBhIGxhcmdlIGJsb2NrIGRlc2NyaXB0
b3IKbGVuZ3RoIG1ha2VzICJidWZmZXJfZGF0YSIgcG9pbnQgcGFzdCB0aGUgNjQtYnl0ZSBzdGFj
ayBhcnJheSwgYW5kIHRoZQp0d28gd3JpdGVzIHRoYXQgZm9sbG93IGFyZSB1bmNvbmRpdGlvbmFs
LgoKVGhlcmUgaXMgYWxyZWFkeSBhICJsZW4gPSBtaW5fdChzaXplX3QsIHNpemVvZihidWZmZXIp
LCAuLi4pIiBjbGFtcCBhCmZldyBsaW5lcyBiZWxvdywgYnV0IGl0IG9ubHkgYm91bmRzIHRoZSBs
ZW5ndGggbGF0ZXIgcGFzc2VkIHRvCnNjc2lfbW9kZV9zZWxlY3QoKSBmb3IgdGhlIHdyaXRlLWJh
Y2sgY29tbWFuZDsgaXQgaXMgY29tcHV0ZWQgYWZ0ZXIKYnVmZmVyX2RhdGEgYW5kIGRvZXMgbm90
aGluZyB0byBib3VuZCBidWZmZXJfZGF0YSBpdHNlbGYuCgpGaXggYnkgcmVqZWN0aW5nIHRoZSBy
ZXNwb25zZSBpZiBoZWFkZXJfbGVuZ3RoIHBsdXMgYmxvY2tfZGVzY3JpcHRvcl9sZW5ndGgKcGx1
cyB0aGUgMyBieXRlcyBhY3R1YWxseSB0b3VjaGVkIHdvdWxkIGV4Y2VlZCB0aGUgYnVmZmVyLCBi
ZWZvcmUKYnVmZmVyX2RhdGEgaXMgZXZlciBjb21wdXRlZC4KCkZpeGVzOiA2YmRhYTFmMTdkZDMy
ZWM2MjM0NWM3YjU3ODQyZjUzZTYyNzhhMmZhICgiW1NDU0ldIGFsbG93IGRpc3BsYXlpbmcgYW5k
IHNldHRpbmcgb2YgY2FjaGUgdHlwZSB2aWEgc3lzZnMiKQpTaWduZWQtb2ZmLWJ5OiBEYXZpZCBG
aXNrIDxsb3JkLnhpZGlvdXNAZ21haWwuY29tPgotLS0KIGRyaXZlcnMvc2NzaS9zZC5jIHwgMyAr
KysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kcml2ZXJz
L3Njc2kvc2QuYyBiL2RyaXZlcnMvc2NzaS9zZC5jCmluZGV4IDkyZTIwYjJkNzJjMS4uOGRlZTAy
Y2ExNDFhIDEwMDY0NAotLS0gYS9kcml2ZXJzL3Njc2kvc2QuYworKysgYi9kcml2ZXJzL3Njc2kv
c2QuYwpAQCAtMzIwLDYgKzMyMCw5IEBAIGNhY2hlX3R5cGVfc3RvcmUoc3RydWN0IGRldmljZSAq
ZGV2LCBzdHJ1Y3QgZGV2aWNlX2F0dHJpYnV0ZSAqYXR0ciwKIAlpZiAoc2NzaV9tb2RlX3NlbnNl
KHNkcCwgMHgwOCwgOCwgMCwgYnVmZmVyLCBzaXplb2YoYnVmZmVyKSwgU0RfVElNRU9VVCwKIAkJ
CSAgICBzZGtwLT5tYXhfcmV0cmllcywgJmRhdGEsIE5VTEwpKQogCQlyZXR1cm4gLUVJTlZBTDsK
KwlpZiAoZGF0YS5oZWFkZXJfbGVuZ3RoICsgZGF0YS5ibG9ja19kZXNjcmlwdG9yX2xlbmd0aCAr
IDMgPgorCSAgICBzaXplb2YoYnVmZmVyKSkKKwkJcmV0dXJuIC1FSU5WQUw7CiAJbGVuID0gbWlu
X3Qoc2l6ZV90LCBzaXplb2YoYnVmZmVyKSwgZGF0YS5sZW5ndGggLSBkYXRhLmhlYWRlcl9sZW5n
dGggLQogCQkgIGRhdGEuYmxvY2tfZGVzY3JpcHRvcl9sZW5ndGgpOwogCWJ1ZmZlcl9kYXRhID0g
YnVmZmVyICsgZGF0YS5oZWFkZXJfbGVuZ3RoICsKLS0KMi40My4wCg==
--00000000000087dbd60663fa6d29
Content-Type: text/plain; charset="US-ASCII"; name="poc_harness.c"
Content-Disposition: attachment; filename="poc_harness.c"
Content-Transfer-Encoding: base64
X-Attachment-Id: 6e400419947712aa_0.2

LyogU3RhbmRhbG9uZSBoYXJuZXNzIGV4dHJhY3RpbmcgdGhlIGV4YWN0IGxvZ2ljIG9mIGNhY2hl
X3R5cGVfc3RvcmUoKQogKiAoZHJpdmVycy9zY3NpL3NkLmMpIGFuZCB0aGUgTU9ERSBTRU5TRSg2
KSByZXNwb25zZS1wYXJzaW5nIGJyYW5jaCBvZgogKiBzY3NpX21vZGVfc2Vuc2UoKSAoZHJpdmVy
cy9zY3NpL3Njc2lfbGliLmMpIGl0IHJlbGllcyBvbiwgd2l0aCB0aGUgcmVhbAogKiBTQ1NJIGNv
bW1hbmQgc3VibWlzc2lvbiByZXBsYWNlZCBieSBhIHN0dWIgdGhhdCB3cml0ZXMgYSBjcmFmdGVk
CiAqIE1PREUgU0VOU0UoNikgcmVzcG9uc2UgZGlyZWN0bHkgaW50byB0aGUgc2ltdWxhdGVkIGJ1
ZmZlciwgc3RhbmRpbmcgaW4KICogZm9yIHdoYXQgYSBtYWxpY2lvdXMvbWFsZm9ybWVkIGRldmlj
ZSB3b3VsZCBwdXQgb24gdGhlIHdpcmUuCiAqCiAqIHNjc2lfbW9kZV9kYXRhIGxheW91dCBtYXRj
aGVzIGluY2x1ZGUvc2NzaS9zY3NpX2RldmljZS5oIGV4YWN0bHkuCiAqLwojaW5jbHVkZSA8c3Rk
aW50Lmg+CiNpbmNsdWRlIDxzdGRpby5oPgojaW5jbHVkZSA8c3RkbGliLmg+CiNpbmNsdWRlIDxz
dHJpbmcuaD4KCnN0cnVjdCBzY3NpX21vZGVfZGF0YSB7Cgl1aW50MzJfdCBsZW5ndGg7Cgl1aW50
MTZfdCBibG9ja19kZXNjcmlwdG9yX2xlbmd0aDsKCXVpbnQ4X3QgIG1lZGl1bV90eXBlOwoJdWlu
dDhfdCAgZGV2aWNlX3NwZWNpZmljOwoJdWludDhfdCAgaGVhZGVyX2xlbmd0aDsKCXVpbnQ4X3Qg
IGxvbmdsYmE7Cn07CgovKiBNaXJyb3JzIHNjc2lfbW9kZV9zZW5zZSgpJ3MgTU9ERSBTRU5TRSg2
KSByZXNwb25zZS1wYXJzaW5nIGJyYW5jaAogKiAoZHJpdmVycy9zY3NpL3Njc2lfbGliLmMpOiBo
ZWFkZXJfbGVuZ3RoIGlzIGZpeGVkIGF0IDQsIGFuZAogKiBibG9ja19kZXNjcmlwdG9yX2xlbmd0
aCBpcyB0YWtlbiB2ZXJiYXRpbSBmcm9tIGJ1ZmZlclszXSwgdGhlCiAqIGRldmljZSdzIG93biBy
ZXNwb25zZSwgd2l0aCBubyBjaGVjayBhZ2FpbnN0IGxlbi4KICovCnN0YXRpYyBpbnQgc2NzaV9t
b2RlX3NlbnNlX3NpbSh1bnNpZ25lZCBjaGFyICpidWZmZXIsIGludCBsZW4sCgkJCQlzdHJ1Y3Qg
c2NzaV9tb2RlX2RhdGEgKmRhdGEsCgkJCQl1aW50OF90IGRldmljZV9ibG9ja19kZXNjcmlwdG9y
X2xlbmd0aCkKewoJbWVtc2V0KGJ1ZmZlciwgMCwgbGVuKTsKCgkvKiBDcmFmdCB0aGUgZGV2aWNl
J3MgTU9ERSBTRU5TRSg2KSByZXNwb25zZSBoZWFkZXIuICovCglidWZmZXJbMF0gPSA0MDsJCQkJ
LyogbW9kZSBkYXRhIGxlbmd0aCAtIDEgKi8KCWJ1ZmZlclsxXSA9IDA7CQkJCS8qIG1lZGl1bSB0
eXBlICovCglidWZmZXJbMl0gPSAwOwkJCQkvKiBkZXZpY2Utc3BlY2lmaWMgKi8KCWJ1ZmZlclsz
XSA9IGRldmljZV9ibG9ja19kZXNjcmlwdG9yX2xlbmd0aDsJLyogYXR0YWNrZXItY29udHJvbGxl
ZCAqLwoKCWRhdGEtPmxlbmd0aCA9IGJ1ZmZlclswXSArIDE7CglkYXRhLT5tZWRpdW1fdHlwZSA9
IGJ1ZmZlclsxXTsKCWRhdGEtPmRldmljZV9zcGVjaWZpYyA9IGJ1ZmZlclsyXTsKCWRhdGEtPmJs
b2NrX2Rlc2NyaXB0b3JfbGVuZ3RoID0gYnVmZmVyWzNdOwoJZGF0YS0+aGVhZGVyX2xlbmd0aCA9
IDQ7CgoJcmV0dXJuIDA7Cn0KCi8qIEV4dHJhY3RlZCB2ZXJiYXRpbSBmcm9tIGNhY2hlX3R5cGVf
c3RvcmUoKSAoZHJpdmVycy9zY3NpL3NkLmMpLAogKiB0aGUgc3RhY2sgYnVmZmVyIGRlY2xhcmF0
aW9uIGFuZCB0aGUgdW5ndWFyZGVkIHBvaW50ZXIgYXJpdGhtZXRpYwogKiBhbmQgYnVmZmVyX2Rh
dGFbXSB3cml0ZXM7IGV2ZXJ5dGhpbmcgYWJvdXQgc3lzZnMsIHdjZS9yY2QgYW5kCiAqIHNjc2lf
bW9kZV9zZWxlY3QoKSBpcyBpcnJlbGV2YW50IHRvIHRoZSBtZW1vcnktc2FmZXR5IGJ1ZyBhbmQg
aXMKICogc3R1YmJlZCBvdXQuCiAqLwpzdGF0aWMgdm9pZCBjYWNoZV90eXBlX3N0b3JlX3NpbShp
bnQgZGV2aWNlX2Jsb2NrX2Rlc2NyaXB0b3JfbGVuZ3RoKQp7CgljaGFyIGJ1ZmZlcls2NF07Cglj
aGFyICpidWZmZXJfZGF0YTsKCXN0cnVjdCBzY3NpX21vZGVfZGF0YSBkYXRhOwoJaW50IGxlbjsK
CWludCB3Y2UgPSAxLCByY2QgPSAwOwoKCWlmIChzY3NpX21vZGVfc2Vuc2Vfc2ltKCh1bnNpZ25l
ZCBjaGFyICopYnVmZmVyLCBzaXplb2YoYnVmZmVyKSwKCQkJCSZkYXRhLCAodWludDhfdClkZXZp
Y2VfYmxvY2tfZGVzY3JpcHRvcl9sZW5ndGgpKQoJCXJldHVybjsKCglsZW4gPSBzaXplb2YoYnVm
ZmVyKSA8IChzaXplX3QpKGRhdGEubGVuZ3RoIC0gZGF0YS5oZWFkZXJfbGVuZ3RoIC0KCQkJCWRh
dGEuYmxvY2tfZGVzY3JpcHRvcl9sZW5ndGgpCgkgICAgICA/IHNpemVvZihidWZmZXIpCgkgICAg
ICA6IChzaXplX3QpKGRhdGEubGVuZ3RoIC0gZGF0YS5oZWFkZXJfbGVuZ3RoIC0KCQkJIGRhdGEu
YmxvY2tfZGVzY3JpcHRvcl9sZW5ndGgpOwoJYnVmZmVyX2RhdGEgPSBidWZmZXIgKyBkYXRhLmhl
YWRlcl9sZW5ndGggKyBkYXRhLmJsb2NrX2Rlc2NyaXB0b3JfbGVuZ3RoOwoKCWJ1ZmZlcl9kYXRh
WzJdICY9IH4weDA1OwoJYnVmZmVyX2RhdGFbMl0gfD0gd2NlIDw8IDIgfCByY2Q7CglpbnQgc3Ag
PSBidWZmZXJfZGF0YVswXSAmIDB4ODAgPyAxIDogMDsKCWJ1ZmZlcl9kYXRhWzBdICY9IH4weDgw
OwoKCSh2b2lkKWxlbjsKCSh2b2lkKXNwOwoJcHJpbnRmKCJjYWNoZV90eXBlX3N0b3JlX3NpbTog
YmxvY2tfZGVzY3JpcHRvcl9sZW5ndGg9JWQgY29tcGxldGVkIHdpdGhvdXQgY3Jhc2hpbmdcbiIs
CgkgICAgICAgZGV2aWNlX2Jsb2NrX2Rlc2NyaXB0b3JfbGVuZ3RoKTsKfQoKaW50IG1haW4oaW50
IGFyZ2MsIGNoYXIgKiphcmd2KQp7CglpbnQgYmRsID0gYXJnYyA+IDEgPyBhdG9pKGFyZ3ZbMV0p
IDogMjAwOwoKCXByaW50ZigiUnVubmluZyBjYWNoZV90eXBlX3N0b3JlX3NpbSB3aXRoIGRldmlj
ZS1yZXBvcnRlZCAiCgkgICAgICAgImJsb2NrX2Rlc2NyaXB0b3JfbGVuZ3RoPSVkXG4iLCBiZGwp
OwoJY2FjaGVfdHlwZV9zdG9yZV9zaW0oYmRsKTsKCXJldHVybiAwOwp9Cg==
--00000000000087dbd60663fa6d29
Content-Type: text/plain; charset="US-ASCII"; name="asan_output.txt"
Content-Disposition: attachment; filename="asan_output.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 6e400419947712aa_0.3

cG9jX2NhY2hlX3R5cGVfc3RvcmUuYzo3NToxMzogcnVudGltZSBlcnJvcjogbG9hZCBvZiBhZGRy
ZXNzIDB4N2YxNmQwNzAwMDgyIHdpdGggaW5zdWZmaWNpZW50IHNwYWNlIGZvciBhbiBvYmplY3Qg
b2YgdHlwZSAnY2hhcicKMHg3ZjE2ZDA3MDAwODI6IG5vdGU6IHBvaW50ZXIgcG9pbnRzIGhlcmUK
IDAwIDAwICAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAgMDAgMDAgMDAgMDAgMDAgMDAgMDAgMDAg
IDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwICAwMCAwMCAwMCAwMCAwMCAwMAogICAgICAgICAgICAg
IF4gCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09Cj09MTUxMjg9PUVSUk9SOiBBZGRyZXNzU2FuaXRpemVyOiBzdGFjay1idWZm
ZXItb3ZlcmZsb3cgb24gYWRkcmVzcyAweDdmMTZkMDcwMDA4MiBhdCBwYyAweDU2MjE1ZjJlOGQx
NCBicCAweDdmZmNkNzdhMjBkMCBzcCAweDdmZmNkNzdhMjBjMApSRUFEIG9mIHNpemUgMSBhdCAw
eDdmMTZkMDcwMDA4MiB0aHJlYWQgVDAKICAgICMwIDB4NTYyMTVmMmU4ZDEzIGluIGNhY2hlX3R5
cGVfc3RvcmVfc2ltIC90bXAvc2RidWlsZC9wb2NfY2FjaGVfdHlwZV9zdG9yZS5jOjc1CiAgICAj
MSAweDU2MjE1ZjJlOTI4ZCBpbiBtYWluIC90bXAvc2RidWlsZC9wb2NfY2FjaGVfdHlwZV9zdG9y
ZS5jOjkyCiAgICAjMiAweDdmMTZkMmEyYTFjOSBpbiBfX2xpYmNfc3RhcnRfY2FsbF9tYWluIC4u
L3N5c2RlcHMvbnB0bC9saWJjX3N0YXJ0X2NhbGxfbWFpbi5oOjU4CiAgICAjMyAweDdmMTZkMmEy
YTI4YSBpbiBfX2xpYmNfc3RhcnRfbWFpbl9pbXBsIC4uL2NzdS9saWJjLXN0YXJ0LmM6MzYwCiAg
ICAjNCAweDU2MjE1ZjJlODMwNCBpbiBfc3RhcnQgKC90bXAvc2RidWlsZC9wb2NfY2FjaGVfdHlw
ZV9zdG9yZSsweDMzMDQpIChCdWlsZElkOiBhZTBjZjI4YTBmNjk2ZjVlMWFkYzNmZjY0Njc3ZjRl
MmUwNGQxMTNhKQoKQWRkcmVzcyAweDdmMTZkMDcwMDA4MiBpcyBsb2NhdGVkIGluIHN0YWNrIG9m
IHRocmVhZCBUMCBhdCBvZmZzZXQgMTMwIGluIGZyYW1lCiAgICAjMCAweDU2MjE1ZjJlOGE1NSBp
biBjYWNoZV90eXBlX3N0b3JlX3NpbSAvdG1wL3NkYnVpbGQvcG9jX2NhY2hlX3R5cGVfc3RvcmUu
Yzo1NwoKICBUaGlzIGZyYW1lIGhhcyAyIG9iamVjdChzKToKICAgIFszMiwgNDQpICdkYXRhJyAo
bGluZSA2MCkKICAgIFs2NCwgMTI4KSAnYnVmZmVyJyAobGluZSA1OCkgPD09IE1lbW9yeSBhY2Nl
c3MgYXQgb2Zmc2V0IDEzMCBvdmVyZmxvd3MgdGhpcyB2YXJpYWJsZQpISU5UOiB0aGlzIG1heSBi
ZSBhIGZhbHNlIHBvc2l0aXZlIGlmIHlvdXIgcHJvZ3JhbSB1c2VzIHNvbWUgY3VzdG9tIHN0YWNr
IHVud2luZCBtZWNoYW5pc20sIHN3YXBjb250ZXh0IG9yIHZmb3JrCiAgICAgIChsb25nam1wIGFu
ZCBDKysgZXhjZXB0aW9ucyAqYXJlKiBzdXBwb3J0ZWQpClNVTU1BUlk6IEFkZHJlc3NTYW5pdGl6
ZXI6IHN0YWNrLWJ1ZmZlci1vdmVyZmxvdyAvdG1wL3NkYnVpbGQvcG9jX2NhY2hlX3R5cGVfc3Rv
cmUuYzo3NSBpbiBjYWNoZV90eXBlX3N0b3JlX3NpbQpTaGFkb3cgYnl0ZXMgYXJvdW5kIHRoZSBi
dWdneSBhZGRyZXNzOgogIDB4N2YxNmQwNmZmZTAwOiAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4N2YxNmQwNmZmZTgwOiAwMCAwMCAwMCAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4N2YxNmQwNmZmZjAwOiAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4N2YxNmQwNmZmZjgw
OiAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4N2Yx
NmQwNzAwMDAwOiBmMSBmMSBmMSBmMSAwMCAwNCBmMiBmMiAwMCAwMCAwMCAwMCAwMCAwMCAwMCAw
MAo9PjB4N2YxNmQwNzAwMDgwOltmM11mMyBmMyBmMyAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAw
MCAwMCAwMCAwMAogIDB4N2YxNmQwNzAwMTAwOiAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4N2YxNmQwNzAwMTgwOiAwMCAwMCAwMCAwMCAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4N2YxNmQwNzAwMjAwOiAwMCAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4N2YxNmQwNzAwMjgwOiAw
MCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4N2YxNmQw
NzAwMzAwOiAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMApT
aGFkb3cgYnl0ZSBsZWdlbmQgKG9uZSBzaGFkb3cgYnl0ZSByZXByZXNlbnRzIDggYXBwbGljYXRp
b24gYnl0ZXMpOgogIEFkZHJlc3NhYmxlOiAgICAgICAgICAgMDAKICBQYXJ0aWFsbHkgYWRkcmVz
c2FibGU6IDAxIDAyIDAzIDA0IDA1IDA2IDA3IAogIEhlYXAgbGVmdCByZWR6b25lOiAgICAgICBm
YQogIEZyZWVkIGhlYXAgcmVnaW9uOiAgICAgICBmZAogIFN0YWNrIGxlZnQgcmVkem9uZTogICAg
ICBmMQogIFN0YWNrIG1pZCByZWR6b25lOiAgICAgICBmMgogIFN0YWNrIHJpZ2h0IHJlZHpvbmU6
ICAgICBmMwogIFN0YWNrIGFmdGVyIHJldHVybjogICAgICBmNQogIFN0YWNrIHVzZSBhZnRlciBz
Y29wZTogICBmOAogIEdsb2JhbCByZWR6b25lOiAgICAgICAgICBmOQogIEdsb2JhbCBpbml0IG9y
ZGVyOiAgICAgICBmNgogIFBvaXNvbmVkIGJ5IHVzZXI6ICAgICAgICBmNwogIENvbnRhaW5lciBv
dmVyZmxvdzogICAgICBmYwogIEFycmF5IGNvb2tpZTogICAgICAgICAgICBhYwogIEludHJhIG9i
amVjdCByZWR6b25lOiAgICBiYgogIEFTYW4gaW50ZXJuYWw6ICAgICAgICAgICBmZQogIExlZnQg
YWxsb2NhIHJlZHpvbmU6ICAgICBjYQogIFJpZ2h0IGFsbG9jYSByZWR6b25lOiAgICBjYgo9PTE1
MTI4PT1BQk9SVElORwpleGl0OiAxCg==
--00000000000087dbd60663fa6d29--
