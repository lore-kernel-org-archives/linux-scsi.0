Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232599;
	b=pqiANZvfOcLDZEE4NWBTu+dEaEtrY+Pw3cKcCgGBaaFB4JzzoDyKJoJYCo1ix0JIDCNb
	 XbtrrDsbBMFpQ8J8Efr6rn7m7r+AA8yoiXkC9Az7+Xjw7h9SNT806lLM22+8lDJM9xA4G
	 q5jGntReL4r7CppqEmUCTg3hHBvIuZZ/dCQKXKB0KnmoXm1LHqUb/NNpktj/eTLsBj7BD
	 s2+xFmFls7deQrpNDvh3sjfw3Ynbo/jTTf0qZA12AB9tUVg41id5KclbfqNTT0t8cGMYW
	 lqmjViDGzsUcYBJgTn2zfsgqFwCVI5EeA8DJwSqqVIMsREfcelin5PfZNGrMdMs+X2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9yacg+im6RO+MY6NGvPdW4DDt7vvD27eq7Rs83LQ8zI=;
	b=zGtI39Q8v2XPM7qtgF3qQuiKuCBHEJvbuAy2mhq62xMqsZhrxLfzhsGDcrSFE2APYxUA
	 L95juDaUxAXBtSFVC8Kjn0I6uL4WxWUBUd24g2EC8oWWxOID3kBh3APHYN/w5MqFERBRb
	 1CVFqFs3tddJWVsiJK4jx5NRsIcoj932LNEwflKYuI85cYivQe3se584lHan76xoPrp+0
	 qSeJOumRix+d8ubw2yaSSQX3IgBh1Bty27G3ilnswTzRrH0ny4LA2yiWMSGuSGpgK2Qtg
	 /cZC5but/ba0dJh6YTzqg3DAIrFeh2h2s8lv1VS1Ana7Cfn+O5Y5Tl92FOs69gbgbUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWVQ2mqu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2218606A31D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 07:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWVQ2mqu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449421F00936;
	Mon, 14 Dec 2026 07:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797232599;
	bh=9yacg+im6RO+MY6NGvPdW4DDt7vvD27eq7Rs83LQ8zI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kWVQ2mqueLP4j4Q3kr8Z8VpJ81qqfzPwontfXVI3BtzoBu+ZvCw5gC5yxaDzIjOzf
	 CkzEaTuywtEgRzlGKuPXZxWpzV4LBDol3NTsI8W4o6rgFSX5li2itRpugKaXo6Wbba
	 VMtGzj/vzIh4gyNyu+aNfNlZ6D48aw0s6vfOlzVsgd9xf6q3jamx4UWP3p6+OGqVRF
	 NvbQ5twMB2oVbzQDZuYF8gII91HhdT3+ePCHXHNIRliWy6T4oM+tB/Iw3FH5bnjnEN
	 Vi++qs3RfeVo8sdksDiPb08/8O8RuSpx95kEj96rZ+8XZiIa5VUFYr+YQ+wIhmx05T
	 bZn1AGqGqTxNQ==
Message-ID: <sashiko-outbox-267966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: message: fusion: Fix out-of-bounds access in
 mpt_sas_log_info()
Reply-To: sashiko-reviews@lists.linux.dev
To: zzz4android@gmail.com
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261214070843.4643-1-zzz4android@gmail.com>
References: <20261214070843.4643-1-zzz4android@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 07:16:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: message: fusion: commit message contradicts
  mpt_sas_log_info() code
--

commit 131fca861bde979fbc3e15c7a9acabe34d96c818
Author: Peter Zmanovsky <zzz4android@gmail.com>

scsi: message: fusion: Fix out-of-bounds access in mpt_sas_log_info()

This commit updates the guard in mpt_sas_log_info() to return when the
bus type is not SAS or when the originator field is outside the bounds
of originator_str[].

> On the realistic path the first operand is false anyway, because the
> only caller invokes this function when ioc->bus_type is SAS, so the
> guard never fires at all.  The default: arm of the following switch
> does return on an unknown originator, but it runs only after the
> out-of-bounds element has been read.
>
> That read is not a harmless stray string pointer: an out-of-bounds
> char * is loaded from .data.rel.ro and then handed to printk() with
> %s, so a reply frame carrying an undefined originator can fault the
> kernel or expose adjacent kernel memory through the log.

[Severity: Medium]
Is the commit message accurate about the impact of the out-of-bounds
read?

In mpt_sas_log_info(), the switch on sas_loginfo.dw.originator handles
only cases 0 through 2 and returns in the default arm for 3 through 15.
Every out-of-bounds pointer is discarded before any printk() call, so it
cannot be dereferenced by %s or leak adjacent kernel memory.

In addition, originator_str[] is declared without const, so it lives in
.data rather than .data.rel.ro.

The preceding paragraph also conflates ioc->bus_type =3D=3D SAS in
mpt_reply() with sas_loginfo.dw.bus_type !=3D 3 in mpt_sas_log_info(); the
caller checks the adapter bus type, not the bus_type bitfield in the
firmware reply word.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214070843.4643=
-1-zzz4android@gmail.com?part=3D1
