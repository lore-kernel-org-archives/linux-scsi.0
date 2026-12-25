Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187939;
	b=cwoHRsUZOoEUuROZorlrw7YDD0y61sLkHvddvBHIEIt83XK67QA8MJIskEzDiVPJW2h5
	 Sa05aPGTWSE7sY8UBMhuVkDmNuObX2ernDbHWF+V8O5OgXWPtB75f4meA6gL1WYNK+goC
	 D+8FkMQKM63LKdTVfC4D1xYTiqRAsC69h+UtOC7Xt+qb/a1GRFCQ6hG4ahZjSERb84Ymo
	 h1i1WXNBIj5blVCOlQ1aGI18Voxw7fmxlCVJNBYwmjIyCT6UU9UtVzkt0xZHLkJXaDdlY
	 tAp511rKZg5hktelfksBIj+aaYZXwu2gVOdzJDOQnvjUT9erBkJXS8kqAXPzzkHSdjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hwcsbHHsHVrfyK1hN9SXuL6VeQ+NyHuKuZPs2gbFtx4=;
	b=pcU1CR14x3AAl238YoBBO0i0U0d57E116174DWzY51IAAv7IsE+Frp3LUBQc94wqq8I4
	 C3AFi1L5dc9F/KlwVfB9aEz/QZXblAgMeErtS/EAusnYA6s6G2PaUjKyl6tEAH59VQViF
	 Aw5lodNcQWVc+N0fxd2U0bzfmV6va2x8NStqeEJOBIOvInH5jRatw2yptOY7xcbjR3mP7
	 Zu5t9upqNGBoNotAHkrOaaFV6djgwh9xVwl9IXamCsB+pE2ZA+yh3SW6+Bsn5Ii7238rh
	 +hRfpAUqKURHFIy35IX2MhnL5Vyw+iutqsghXyf/OsmA5/kkhTIWK/h8MQSPxy03LDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Orh0D5qj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE2A606A31F
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 08:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Orh0D5qj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D2C1F000D9;
	Fri, 25 Dec 2026 08:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187939;
	bh=hwcsbHHsHVrfyK1hN9SXuL6VeQ+NyHuKuZPs2gbFtx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Orh0D5qjGp00zpL25Cd20V57L5jFmffIHh6oG2VfVfprTkRs59dk3NTkbvv8FZlZU
	 cbI3Fv31SYaBlPyxUUCxe90DqWLRWfMqbMrUd+RT3ZPX2eMkZdjbJdzf4GyZuX303r
	 Zj54ED2lbWKIkpMy+WFRCnxBEJg0m0PfSuPB6Prup4LrDA9NsbcdkQMb+kWI7ToUWZ
	 hgw/Cc90REzs7c2tczKNjbCvhL7aZsf3sRB64sJN4pccxcLvePTvoLcYPSu3UEd4fT
	 mrtrnwO86Qaj3roZkjs89kPe8AjWtY2VmKuemWMMVIK9Ch+H9VFCg8RSwRXEKW0rT4
	 Br+Dsk9FfzLEw==
Message-ID: <sashiko-outbox-288079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: ipr: Fix host_lock and ipr_driver_lock
 ordering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261225083046.36563-1-ginger.jzllee@gmail.com>
References: <sashiko-outbox-288052@kernel.org>
 <20261225083046.36563-1-ginger.jzllee@gmail.com>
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
Date: Fri, 25 Dec 2026 08:38:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: ipr: Fixes tag cites e83b47309f73 instead of f72919ec2bbb
--

commit f92748b9d0ce8effe4d4f7093a3945d1b69ae400
Author: Ginger Li <ginger.jzllee@gmail.com>

> scsi: ipr: Fix host_lock and ipr_driver_lock ordering
>
> ipr_halt() takes ipr_driver_lock and then each adapter's host_lock, while
> __ipr_remove() takes host_lock and then ipr_driver_lock to unlink the
> adapter. A reboot racing with adapter removal deadlocks with interrupts
> disabled on both CPUs.
>
> ipr_probe_ioa() adds adapters to the list under ipr_driver_lock alone.
> Unlink an adapter the same way, before taking host_lock for the sdt_state
> update.
>
> This potential bug was found by an experimental static analyzer
> for concurrency bugs.
>
> Fixes: e83b47309f73 ("scsi: core: Drop Scsi_Host.default_lock")
> Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>

[Severity: Low]
Should the Fixes tag cite commit f72919ec2bbb ("[SCSI] ipr: implement
shutdown changes and remove obsolete write cache parameter") instead?

Commit e83b47309f73 ("scsi: core: Drop Scsi_Host.default_lock") only
converted Scsi_Host.host_lock from a pointer to an embedded spinlock
without changing lock ordering, which prevents backporting to older stable
trees.  The reverse lock order was introduced in ipr_halt() by:

  Fixes: f72919ec2bbb ("[SCSI] ipr: implement shutdown changes and remove o=
bsolete write cache parameter")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225083046.3656=
3-1-ginger.jzllee@gmail.com?part=3D1
