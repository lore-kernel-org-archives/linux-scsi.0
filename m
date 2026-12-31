Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749683;
	b=wJ8lRXTalv3A0lm5zGzAwiMya2SwjrWLpTx1tcxmp6Yq9PvKNVHPejnYcN01dGkVvoXR
	 wj0yHAFrYNt5Y7nayVKkULjfyJmDqw+pOPIwipxdorMR9iAmwp2roQodPw6C8Ju0zRXtb
	 zz3gox2gAtq4RdLH4zvCO9qWm4F6QMYK1mMDmVi2Xk9mH+t71chyGwaJIWGKsfslJJhLa
	 w2pdw2gLCvXk9qSf5hg+RGOuwkPFIjK4Eujpd3wFJOY2Q2F7ZC1o986qO967AgeEQZfTd
	 ngfIQMU7Z/CrAgRLuKCflhq89zxc88Oy95oo4WzB9Jhv0PgyDjb4mBdJ0arTeVCcMYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WqrEBroehfH+2pWO53QhFxE8oBDfSsO8qc7NTLz/R6E=;
	b=SGpSsxsmcyYYi6RRsi4D4FHcJgmFU15OeyNxKusre9VwDYNPPg7kI4tEgtp0MSyan0eY
	 MC4KTN2MPWqVhE8bWE3b0WI1AIFWZNRt6sHU+4+7Wysk1VbUW5Jta6GlPpRR73SyqcAdX
	 tUd+A9Ubf7AoywhCxqxUS/f8ztUG6Ak3hkZ4dNWgADNlE/ShqukNdjxjnoCwsIsryy7e9
	 Sgcwex82OEJCVL2R1gulxC/PG8u60O6cFM+n1zr8CzIsuGe9mZpqhjSh5qoIz7jaK6tf/
	 QdAHBe7ij5F0ohvIOjIrBk3H02Y22LT3b50bwEttd9IDPyzwyKOUyls5FnURSn5RPkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah+BYG8f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6200606A31F;
	Thu, 31 Dec 2026 20:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah+BYG8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1C21F000C4;
	Thu, 31 Dec 2026 20:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798749683;
	bh=WqrEBroehfH+2pWO53QhFxE8oBDfSsO8qc7NTLz/R6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ah+BYG8frI9VTVPqvHXKJ7VGXW8LqL8hdNAqb1jSGXcWMPsyRyYQCK48OoE0ynkvn
	 QW2a1brBq8rbLxeR/ybS/AZmKp13Mtzdl3gpjjHejGSa7ZcuFSWGYlQGbjb3FuGgM4
	 qq0hEz94iT1L39gi/y2u5lhBkMnJ0CFah72xYIJGVAm6QRe+lCfBFN9zveRqkywV4c
	 ZyRiG/7tIyxmDQq8LxsK+jgcLnVSxoCJ8/QkqkVrmT/3MmZgJ5uOgCqFVEh+xOrjQf
	 VQai3A5qT3JfkuhsbjsXAz+71GaSHMLOHBOSsWdvI+Hk0GW6ifmP5q/stpbrHoHyIL
	 ZgLkcbWpMJB4A==
Message-ID: <sashiko-outbox-294252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: tcmu: hold a reference while on timedout
 list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261231203122.3228400-1-0xbeac@gmail.com>
References: <20261231203122.3228400-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 20:41:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: target: tcmu: canceling tcmu_unmap_work in param setter
  leaks udev kref
- [Medium] scsi: target: tcmu: module exit cancels tcmu_unmap_work and
  leaks udev kref
- [Low] scsi: target: tcmu: dead timedout_entry unlink left in
  tcmu_dev_kref_release()
--

commit bda3865ad1c1564ff723cee10ea8b309cfff328d
Author: Yuansheng Yang <0xbeac@gmail.com>

scsi: target: tcmu: hold a reference while on timedout list

This patch takes a kref on udev when adding it to timed_out_udevs in
tcmu_device_timedout() and drops it in check_timedout_devices() after
releasing udev->cmdr_lock.

> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_co=
re_user.c
> index 481b16f3e61eb..71f0fdc652fd4 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -1554,8 +1554,10 @@ static void tcmu_check_expired_queue_cmd(struct tc=
mu_cmd *cmd)
>  static void tcmu_device_timedout(struct tcmu_dev *udev)
>  {
>  	spin_lock(&timed_out_udevs_lock);
> -	if (list_empty(&udev->timedout_entry))
> +	if (list_empty(&udev->timedout_entry)) {
> +		kref_get(&udev->kref);
>  		list_add_tail(&udev->timedout_entry, &timed_out_udevs);
> +	}
>  	spin_unlock(&timed_out_udevs_lock);
> =20
>  	schedule_delayed_work(&tcmu_unmap_work, 0);

[Severity: Medium]
Can canceling tcmu_unmap_work in tcmu_set_global_max_data_area() leak
udev->kref?

find_free_blocks() re-arms tcmu_unmap_work with a 5-second delay that
schedule_delayed_work(..., 0) here does not shorten.  Raising
global_max_data_area_mb in that window runs cancel_delayed_work_sync() in
tcmu_set_global_max_data_area() without draining timed_out_udevs.

That strands udev on timed_out_udevs with a permanent kref leak, so
tcmu_dev_kref_release() never frees udev or its data pages.  Skipping the
cancel while timed_out_udevs is non-empty, or giving timeout handling its
own work item, would avoid the leak.

[Severity: Medium]
What happens if the device is destroyed and the module is unloaded while
udev is still queued on timed_out_udevs?

tcmu_destroy_device() deletes cmd_timer and qfull_timer and drops the
configure kref without flushing tcmu_unmap_work, so core_delete_hba() can
drop the module reference while udev->kref is still held by
timed_out_udevs.

tcmu_module_exit() then calls cancel_delayed_work_sync(&tcmu_unmap_work)
instead of draining timed_out_udevs.  That leaks udev and any expired
tcmu_cmd entries still in udev->commands, causing kmem_cache_destroy() on
tcmu_cmd_cache to run with active objects still allocated.

Flushing the timeout work in tcmu_destroy_device() after deleting the
timers would ensure check_timedout_devices() drops the reference before
teardown finishes.

> @@ -3312,6 +3314,8 @@ static void check_timedout_devices(void)
> =20
>  		mutex_unlock(&udev->cmdr_lock);
> =20
> +		kref_put(&udev->kref, tcmu_dev_kref_release);
> +
>  		spin_lock_bh(&timed_out_udevs_lock);
>  	}

[Severity: Low]
Now that timed_out_udevs holds a kref until check_timedout_devices()
unlinks udev->timedout_entry and calls kref_put(), can the timedout_entry
unlink in tcmu_dev_kref_release() ever be reached?

tcmu_dev_kref_release() still takes timed_out_udevs_lock to check and
delete udev->timedout_entry, which is dead code under the new reference
lifetime and can be removed or replaced with a WARN_ON_ONCE().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203122.3228=
400-1-0xbeac@gmail.com?part=3D1
