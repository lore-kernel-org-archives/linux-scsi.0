Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943860;
	b=4D2TXoZn3fU6+KfIFGMFhHrUHFFEELZrLT+g6XsBa2cB5fW78U/PjwObcvgYXTQhuWl3
	 /sjaQNieF04aGGDae8AdyB3gv3QZvlMdCHYRAAfgZC6tk1vrBgtVYFou4aOWEkdClBL7G
	 lk8AOaAeimPpUWaqBJscOPzKFLCgcaPaKwkGe+be/JUOteYbSrkmK4NgaZOHMSBrpUh/V
	 COGIMbk3/AENSkYS9vnC/yd+oKsnXruQg3iI2RIadl7b63vXbxiER/4lkHP7Sib1joBuz
	 HT1tQanFO/J+3H6QSOVuEpjuAeDGGL4nV4jKxjk7a5MV3RAGqXv8cRaaE2mChJF68EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IDbQ4KS6kNz7aEz6PCS1WsACDJdkq5X/HMZamnEbH4w=;
	b=N5GGNu4ZrTeb7DVL1knPb+0rlfYP0o4K4VHv3CxG11QyNQ3b4gXKz7URI+ao7H4O+8B7
	 h2hVR7DQxV1zaeE6USAYWGvKyLOXyyvAL1X4SSOnftGUvTOVdpZRvQinn86ZQoi3nh9Bi
	 5jL6p5ML6Nis35F7YvsAXiM6rCiksWRL7MYjQ0YWyqTOVfaXPD81dRVIYHmghjYIaU0jl
	 BMKmPyK9jSoU6p2CZTHwvHxaDSfoIpiAS0UmnML+fGb/rcgKI6mExwEZSFHtUxgXOTg3l
	 xnsf/s8hK2RYXK7YhESu1X3dOBEqSBphJ/1763RV/+qiYDJE9Y+8X5x88NjLXyGl+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKiaRs2E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B3A606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKiaRs2E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD481F000D9;
	Tue, 22 Dec 2026 12:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943859;
	bh=IDbQ4KS6kNz7aEz6PCS1WsACDJdkq5X/HMZamnEbH4w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TKiaRs2E0Vn9cdwa7NCRZtAaFWmelyYwyxu2cUThaPEqMgsnw7JAVJg2+ZHRvOUMT
	 7DHwnxnsu6VwyGGxkpisn49y12K4XR6d2auaJ0p5SPsD4e4fFLSg3Dp4AkQzuAA2o2
	 Roijw4aK12d8iLn+j5KXucOjK5mXYboqUBC44sSDcWnJSUvfCWaJ3YCOViEIOtgh42
	 XC+rQxJpyWWK7820AZkiWXVGxZpJgvlLKAJm7yccbxRjn1sh2h4nCn7qBLuZvijJuN
	 8avV+y4K7S4kmVM4YN2GOZVVhkK0mM5I9Tia6OWEWyYM4iLRH+JrCXeH89OZSvYPw1
	 r9mZe2Mjax0eg==
Message-ID: <sashiko-outbox-284311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] scsi: ufs: core: Schedule EH and fail retries on
 resume error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Po-Wen Kao" <powenkao@google.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222122110.689729-10-powenkao@google.com>
References: <20261222122110.689729-1-powenkao@google.com>
 <20261222122110.689729-10-powenkao@google.com>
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
Date: Tue, 22 Dec 2026 12:50:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: ufs: __ufshcd_wl_resume() EH trigger races with
  ufshcd_link_recovery()
- [Low] scsi: ufs: unpaired READ_ONCE(ufshcd_state) in
  __ufshcd_wl_resume()
--

commit 5e62ed1e4be6af5dd80696ac2b41d480298869e9
Author: Brian Kao <powenkao@google.com>

scsi: ufs: core: Schedule EH and fail retries on resume error

This commit schedules fatal error recovery via
ufshcd_force_error_recovery() when __ufshcd_wl_resume() fails, and
fast-fails subsequent resume retries with -EIO while hba->ufshcd_state
is UFSHCD_STATE_EH_SCHEDULED_FATAL or UFSHCD_STATE_ERROR.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 4df28d819ed1e..78db909be7107 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -10646,6 +10646,12 @@ static int __ufshcd_wl_resume(struct ufs_hba *hb=
a, enum ufs_pm_op pm_op)
>  {
>  	int ret;
>  	enum uic_link_state old_link_state =3D hba->uic_link_state;
> +	enum ufshcd_state state =3D READ_ONCE(hba->ufshcd_state);
> +
> +	/* Fail retries fast while runtime_error is 0; fatal EH recovers PM. */
> +	if (state =3D=3D UFSHCD_STATE_EH_SCHEDULED_FATAL ||
> +	    state =3D=3D UFSHCD_STATE_ERROR)
> +		return -EIO;
> =20
>  	WRITE_ONCE(hba->pm_op_in_progress, true);

[Severity: Low]
Is this unlocked READ_ONCE(hba->ufshcd_state) a data race against the
plain writes to hba->ufshcd_state?

All writers in ufshcd.c (such as ufshcd_schedule_eh_work(),
ufshcd_err_handler(), and ufshcd_remove()) assign hba->ufshcd_state
without WRITE_ONCE() while holding hba->host->host_lock, which violates
LKMM and triggers KCSAN warnings when resume overlaps with error
handling.  Either reading hba->ufshcd_state under host_lock here or
pairing the writers with WRITE_ONCE() would close the race.

> @@ -10744,6 +10750,8 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba=
, enum ufs_pm_op pm_op)
>  	if (!ret)
>  		ufshcd_clk_gating_resume(hba);
>  	WRITE_ONCE(hba->pm_op_in_progress, false);
> +	if (ret)
> +		ufshcd_force_error_recovery(hba);
> =20
>  	return ret;
>  }

[Severity: Medium]
Can ufshcd_force_error_recovery() race with an already-dispatched
ufshcd_link_recovery() and leave W-LUN PM unrecovered?

If a hardware error queues eh_work while __ufshcd_wl_resume() is
running, ufshcd_err_handler() checks ufshcd_in_wl_rpm_callback()
without serialization and commits to ufshcd_link_recovery(), which
returns early without calling ufshcd_recover_pm_error():

CPU0 (__ufshcd_wl_resume)      CPU1 (ufshcd_err_handler)
pm_op_in_progress =3D true
...                            ufshcd_in_wl_rpm_callback() -> true
resume fails, unwinds
pm_op_in_progress =3D false
ufshcd_force_error_recovery()
  force_reset =3D true
  state =3D EH_SCHEDULED_FATAL
  queue_work(eh_work)
                               ufshcd_link_recovery()
                                 force_reset =3D false  <-- wipes EH trigger
                                 state =3D UFSHCD_STATE_RESET
                                 ufshcd_host_reset_and_restore() -> 0
                                 state =3D UFSHCD_STATE_OPERATIONAL
                               return  /* skips ufshcd_recover_pm_error() */
                               [re-queued eh_work]
                               ufshcd_err_handling_should_stop() -> true

Because ufshcd_link_recovery() clears hba->force_reset and resets
hba->ufshcd_state, the re-queued eh_work exits immediately in
ufshcd_err_handling_should_stop().  That leaves ufs_device_wlun in
RPM_SUSPENDED with runtime_error =3D=3D 0, hba->clk_gating.is_suspended
still true, and consumer LUNs stalled in blk_queue_enter().

Conversely, if ufshcd_link_recovery() fails while racing with
__ufshcd_wl_resume()'s unwind or parent suspend, it sets
UFSHCD_STATE_ERROR; the re-queued eh_work again bails out in
ufshcd_err_handling_should_stop(), leaving the host dead so all later
resumes fast-fail with -EIO.  The same overwrite can happen when
ufshcd_eh_timed_out() calls ufshcd_link_recovery() directly while
pm_op_in_progress is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122110.6897=
29-1-powenkao@google.com?part=3D9
