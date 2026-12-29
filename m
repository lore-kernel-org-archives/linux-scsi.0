Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521996;
	b=WOBTlYzeVmVCAcVbH0oA74M4PwyfHDSfv4grZN6Tv0jPAbRH/RG1HyuG8ceb4Ezubt3N
	 BW/x98ujf2Yz4w1hxypotR0Nd56G2b6YC/9kHhlLiD8q2HZXgtBp8UTepTihTUyhVaTEj
	 QQwanBEmoI7w9Yviuq4JYhOovh07z5i80wLNRIj9Ud3eBOID8bg4XbCVZMQfrSKbmltCj
	 hown3EHBJtag6FtH+GJkroOyyfFKTC63tLO2hss9+mnqGq1pMb+dF7h6ySyAZk3Ev/Y33
	 1eDPDPWHNXB1u0YOoFj3HaHWcjFNclkNz/cyQu/5RC/EjzSx3zrY3kgzKOPflqUMNWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521996;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LrPF3CfOmEcVWL8Q6NfJGQ4ZnFvYV9kY0+s17W5Fyfw=;
	b=jWapyUMImtuS1VOubck07sDsAwQ5gC0Fr7FKmZg3ChaNuGVyOxFMph+L1dUQ6RnM0Pth
	 Y8hSGQnQC+UAsU4esmm2CVM6ehiNc5+KdUbCELrfGONTlJFmmyZUK9UQGZ1iAnCxiMM4l
	 rC5b/TBGCK1cxPcaASO8BjXhfYvRcV3BW8zaEZqtugzX4uD99HPtuFBuBUEC4LhnpmKXO
	 Vp3mkw8MCjq8WKA9tmpyNtn+/6k95HoVAcalhIM+HukVQDzO2V9tseChUYWhbcaMvQ9a9
	 l5qElBYXIPzB9sgrbWiTmtrR3C8v9LTHGADrVV1UEsikUZIrRQkn/9nSDYjeSnzVfIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYW+qkCJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCFA606A31F
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYW+qkCJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCC281F000D9;
	Tue, 29 Dec 2026 05:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521996;
	bh=LrPF3CfOmEcVWL8Q6NfJGQ4ZnFvYV9kY0+s17W5Fyfw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mYW+qkCJNmtpVVBW/roaiGRpMKntFVaOk1Xqx+JEOxipLMBwOrOJNbouZYdlIpRwy
	 PDjFa3rtK3sQY9JfyHhleFYomnB+Cv3Xrkm2cw7iF5XxvDEYHJxXNBI9rNuyaESZ06
	 kv1VkcMrirA7n9GL3ALSjkmjmX5pWwzFXzkF+v3MNy68Pr6OZHVELRCLk/L9Shsc2R
	 dAJXeBQnK5sRjq3mQ9tverf478NCMX0gIqRVDTN/FZPCqvcUIJ5aS3bxI8037WFw+N
	 LtUqbdLLJGj6JmzMJtjG8ddjeJ4URQB19KU8DTjmlJT4ZHBd66kxbGTIdUmivroWFe
	 1pDCDMTYuTIUA==
Message-ID: <sashiko-outbox-291176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] scsi: sd: fix cache_type_store() race with
 sd_read_cache_type()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261229051702.297405-2-dlemoal@kernel.org>
References: <20261229051702.297405-1-dlemoal@kernel.org>
 <20261229051702.297405-2-dlemoal@kernel.org>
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
Date: Tue, 29 Dec 2026 05:26:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: sd: cache_type_store() still mutates cache_override
  outside limits_lock
- [Low] scsi: sd: inaccurate Fixes trailer in commit message
--

commit c772e6951b011bea2d4f84826f190b67bb33323d
Author: Damien Le Moal <dlemoal@kernel.org>

> scsi: sd: fix cache_type_store() race with sd_read_cache_type()
>
> cache_type_store() and sd_read_cache_type() may both set a SCSI disk WCE
> and RCD flags without any mutual exclusion. Since sd_read_cache_type() is
> called with the disk queue limits locked (after a call to
> queue_limits_start_update()), move setting WCE and RCD in
> cache_type_store() under the same queue limits lock, after calling
> queue_limits_start_update().
>
> Fixes: 1122c0c1cc71 ("block: move cache control settings out of queue->fl=
ags")
> Cc: stable@vger.kernel.org
> Signed-off-by: Damien Le Moal <dlemoal@kernel.org>

[Severity: Low]
Is 1122c0c1cc71 ("block: move cache control settings out of queue->flags")
the right Fixes target?  That commit moved cache control into queue_limits,
but the unlocked sdkp->WCE and sdkp->RCD updates in cache_type_store() were
already present from 39c60a0948cc ("[SCSI] sd: fix array cache flushing bug
causing performance problems").  Should this be:

  Fixes: 39c60a0948cc ("[SCSI] sd: fix array cache flushing bug causing per=
formance problems")

> diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
> index 92e20b2d72c18..2c1e748967785 100644
> --- a/drivers/scsi/sd.c
> +++ b/drivers/scsi/sd.c
> @@ -305,10 +305,9 @@ cache_type_store(struct device *dev, struct device_a=
ttribute *attr,
>  	if (sdkp->cache_override) {
>  		struct queue_limits lim;
> =20
> +		lim =3D queue_limits_start_update(sdkp->disk->queue);
>  		sdkp->WCE =3D wce;
>  		sdkp->RCD =3D rcd;
> -
> -		lim =3D queue_limits_start_update(sdkp->disk->queue);
>  		sd_set_flush_flag(sdkp, &lim);
>  		ret =3D queue_limits_commit_update_frozen(sdkp->disk->queue,
>  				&lim);

[Severity: Medium]
Does moving only sdkp->WCE and sdkp->RCD under q->limits_lock fully fix the
race with sd_read_cache_type()?

Earlier in cache_type_store(), sdkp->cache_override is still written outside
q->limits_lock.  Because cache_override shares the same unsigned bitfield
word in struct scsi_disk with WCE, RCD, and DPOFUA, an unlocked write
performs a non-atomic read-modify-write that can clobber concurrent updates:

CPU0                              CPU1
cache_type_store()                sd_revalidate_disk()
                                    queue_limits_start_update()
                                    sd_read_cache_type()
                                      if (sdkp->cache_override)  // 0
  sdkp->cache_override =3D 1            sdkp->DPOFUA =3D ...
    (unlocked bitfield write)           <-- bitfield update clobbered
  queue_limits_start_update()

Testing sdkp->cache_override outside q->limits_lock also lets concurrent
cache_type_store() calls race on which branch they take or overwrite a
completed scsi_mode_select() with stale temporary settings.  In addition,
mutating sdkp->cache_override before sysfs_match_string(), scsi_mode_sense(=
),
and scsi_mode_select() leaves cache_override modified when any of them fails
with -EINVAL.

Storing the temporary prefix in a local variable until buf is validated, and
updating sdkp->cache_override under q->limits_lock alongside WCE and RCD (or
after scsi_mode_select() succeeds), would close these windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229051702.2974=
05-2-dlemoal@kernel.org?part=3D1
