Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942824;
	b=y9Guz5cXC8WG/CJn4KnI30WAjzvoiwTzJN4NfQu1++u8IH6QHMPfocllvgT4JINUxCVh
	 7tmBsmCvRDAarstWANMOzk2EttIyGMr6MyGmdExr/p3tC9oELAr8r8vKu0CnkfZ/qJg/m
	 uyOvPS+i8+Uzh/422ZBIezCcIUvGXit9SyUokCJ2BS4DgTgNVzrmGN3MJihTWNUw8ALBq
	 bSy5QMkmQrHq11g2OxXMWH0kt+1jDn+UMpTgbeQiZmePgw1UgHoV6sVbuHlJ69W6UI5rq
	 6eAOR2F41MfdMUmTCkBbpZzNTDjxBWEY9/kwP3xe1E/dfd6lpA3Oioy5UJkq9rNNZLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5q3ycjId0JHkVZbKFyiWJPLlOcAyymkatR7+mYLl+yc=;
	b=esHv+M757iHkMMcjMg/7A4j1nCBLPriDwgQ3ugZoZSIxnYhoTVhV1oSTv8AcTmC6Tvwd
	 09nNjxOWJaohPKH06qD1qM7t2nobNOohjTQ7cFDijjthy0hXG4Zqzk9q31vAT7SpnEfhf
	 Q5EgawovG2MPjNYGZw3DYPNtD3NBwM7sk1xVRhOp1diEgzJhp27VsL5b36ZG/AxLbJ6nZ
	 nVsYbVGIFQpa2JYua6IZK7AQBXLJat4QMzymuZOTu4PCEspC0PXyuEkb1rP5bfJfnfkPQ
	 /sZlNCZkfyPSYMIrbH7JDHCrdnblbWlH1Zg0VwLD0Q/IQvLh7o1y6bHm8PXO7f0yfxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdrW2+db;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C42606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdrW2+db
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EE541F000DA;
	Tue, 22 Dec 2026 12:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942824;
	bh=5q3ycjId0JHkVZbKFyiWJPLlOcAyymkatR7+mYLl+yc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OdrW2+dbGvJ2uUKxBBJGYKT9yXxryxYcQNn/IRSMOslu6azNJ1FcZlCAnmSvVje3P
	 zcCTAn0xP2qtqwh6SA97lpKIHpmUJyx8EVIghVAke2+OABJp7u5K99AfehqfSSJZXF
	 p0k5fMVTYbJSVLKJwH79RdiylWao/QGAIQnllPhwlv/cDhgDL8tb9m9rcF+EjeJDRA
	 TpHS4dVtze3OaZ441/Bf1enuSCFC9FjNRNUe5dkSZf9of44QFd7UnL/LHtxJKaVQB9
	 XCQtrjiRh8lYoZCW5VgDjWTe9wxo6Heli2l+s1n9mDS56lry2dGMFPiRIUdmLQo9iL
	 PTc+dArGrMSSw==
Message-ID: <sashiko-outbox-284264@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] scsi: ufs: core: Fix clock gating suspend hold
 accounting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Po-Wen Kao" <powenkao@google.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222122110.689729-6-powenkao@google.com>
References: <20261222122110.689729-1-powenkao@google.com>
 <20261222122110.689729-6-powenkao@google.com>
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
Date: Tue, 22 Dec 2026 12:33:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: unlocked pm_runtime_status_suspended() races in
  ufshcd_recover_pm_error()
--

commit 363d2415eaea58f8d42a38d7b5ba16589c18f4b4
Author: Brian Kao <powenkao@google.com>

scsi: ufs: core: Fix clock gating suspend hold accounting

This commit moves clock-gating suspend hold tracking into
ufshcd_clk_gating_suspend() and ufshcd_clk_gating_resume(), keeps the hold
across failed system resumes as well as runtime resumes, and releases it in
ufshcd_recover_pm_error() when the W-LUN is not suspended.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 605bff02526f3..3d4b730394754 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c

[ ... ]

> @@ -6958,6 +6991,9 @@ static void ufshcd_recover_pm_error(struct ufs_hba =
*hba)
>  		resume_sdev_queues =3D true;
>  	}
> =20
> +	if (!pm_runtime_status_suspended(wlun_dev))
> +		ufshcd_clk_gating_resume(hba);

[Severity: Medium]
As reported by Bart Van Assche on v1 [1], can this lockless
pm_runtime_status_suspended() check drop the clock-gating suspend hold while
a concurrent __ufshcd_wl_resume() is still running?

pm_runtime_status_suspended() only checks runtime_status =3D=3D RPM_SUSPEND=
ED
without wlun_dev->power.lock, so it returns false during RPM_RESUMING. If
a failed runtime resume leaves wlun_dev RPM_SUSPENDED with runtime_error
zero, a concurrent caller can re-enter __ufshcd_wl_resume() during EH:

CPU0 (eh_work)                    CPU1 (rpm_dev_flush_recheck_work)
ufshcd_err_handling_prepare()
  ufshcd_rpm_get_sync() -> err
                                  ufshcd_rpm_get_sync()
                                    rpm_resume(wlun_dev)
                                      status =3D RPM_RESUMING
                                      __ufshcd_wl_resume()
ufshcd_recover_pm_error()
  !pm_runtime_status_suspended()
    ufshcd_clk_gating_resume()    <-- drops hold during resume
ufshcd_err_handling_unprepare()
  ufshcd_release()
    queue gate_work               <-- gates clocks while resume runs

Because __ufshcd_wl_resume() does not call ufshcd_hold(), dropping the
suspend hold lets ufshcd_gate_work() gate host clocks and enter hibern8
while __ufshcd_wl_resume() is still accessing controller registers.

Saving hba->is_sys_suspended before clearing it and calling
ufshcd_clk_gating_resume() only when pm_runtime_set_active(wlun_dev)
succeeds, or when is_sys_suspended was set and runtime_status is RPM_ACTIVE
under wlun_dev->power.lock, avoids this race.

This is resolved later in the series by commits "scsi: ufs: core: Disable
W-LUN runtime PM during error handling" and "scsi: ufs: core: Activate
suspended devices in PM error recovery", but leaves a window for bisection
and standalone stable backports.

[1] https://lore.kernel.org/r/4892fd2d-f7bc-4e07-9144-62dd027ba6fd@acm.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122110.6897=
29-1-powenkao@google.com?part=3D5
