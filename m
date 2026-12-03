Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259370;
	b=QIzTixeEtzEJ5ycxDDl4mD8SvQnoTAhIgRj5HJoEnWBls/er0whZlpiVXcOLiS5qdbZU
	 cD3DsaKxS4WM/Tb4uUf8+mj6o8REhMbM5Zp40l6KgikipYXvWbZ2+HGexbtt0FkuCEXep
	 2Srtn4wacaIw4X3NcZiaUzNn9WGi6K5OzLjOCy05mghbixGDVP7S8PwUggoyzgAQPhUW3
	 cB1U2vcZ0ZaNzxCWJ/lrfEKiK7h3VBOSnlSodD3afOhO+35fiEUthaa5wBw1P72uwY3uG
	 VRz9MuKk7x5hm08ce4v0eVVm9LBBE8jAH00ibm/hBU83KAB9ju9zH+WuT8Dcte70/Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0sCMymM5BpQ0zeVBy7uGEqgM9hphGlMUaBYosfDsoR8=;
	b=c1L7WAGW4weZpKKMomFHiuhATsTIVhghNyZN4nej1yBjRIOlECVQ4j3FSixdP5GUl8BW
	 S91enkoQt6LIBUn7DnXEEjtIwyze2NeCrbZQCDwHoqNMgh+/7WOWqP0Ul1vNo/Ee/ZoX3
	 b94IPRyfTCnzV3QeITjTBLLVBth5A4p64KtVSQpqSim4e8Ps2XiWouLu83wF6AUGftL2Q
	 jsn416h6f8deiMz697OFPrmtvItvcR/W8U770aYtiMNaNj+bYS284cCWXIlSO3eHerGy2
	 wdO6nstCMypyIiu5he8ipdRMyRZXTJfwN+31Zx1i3vwNwp0/Hi2mvdjICyaNFfOgk7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PjQMFDCq;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AE0606A322
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 00:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PjQMFDCq
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ad3ef75223so9971851fa.1
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 16:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796259368; x=1796864168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0sCMymM5BpQ0zeVBy7uGEqgM9hphGlMUaBYosfDsoR8=;
        b=PjQMFDCqqseaxRE+d3EztVsoY2ANctX96JKfYiZ9QT25ndq6PfB0H47kpzuU2k0cDo
         BjNL4uTUzkPVmglkR13SdJralt9QAbkeOCNVoWSuKdlSL89cpUfMNn1m9LOIa1Kjtsw7
         QFzkzfyO++YZGXCfEKV5ZTD4VPi7lU78p0SZbUYXGsS0IfxQa9Le8PeY/GHiJ2xaBvaz
         +yBiSi8dAxFvNUfClsXqtriOkyEWldVPe371cGUyk6dARrZC7yY2mk3sEAsTZmr2zP2D
         ve4hVnqRQE2qiuzfSmT++maFugbaoAIigL7i85Rl/ZUkacdhhhita1o7XkbyLdodLaw9
         kR/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259368; x=1796864168;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sCMymM5BpQ0zeVBy7uGEqgM9hphGlMUaBYosfDsoR8=;
        b=niq9MOu0BCFPSh7HQY3d98uk+6VyA7a9a079vcNAU33tO3ETqxOEazSfEcVCzWJbHn
         dusxND8o7QpLA3mM04bBX8qW0u6gjMoKliCw5EHVMwdqCZMuOECsCW4P9Z2M/0OKoONk
         FPn0DmlIff1aLltDiTZ48P3f97UGZSG5RXWLfS5FACb6SzjY4xokq5yeVo0x9N34pqka
         8uifbDF0MijLvDykSFbPPiQw7J1pA9A9yphAghiC022VAnYF60JBH8jOgC8muOkPehYV
         bEaqDCdV0mrES3/hfOcuW0Jii2Et/wuQqiBk9vsZHzHay0diCICYW7ES1CKgTXvUT8jE
         ADKg==
X-Gm-Message-State: APuU4Z9jB2cO27XM5Af9AG03BSelHfpDDBzFNLoTbTO2UaVW3fAu2wmn
	NxUtXcE09a8BOegs4VfVy2nZ5AiGjcjpKWzcjq+H9HKy8veyoLu/b+0GHsBbfizLnAUN96sWIcg
	7bv4acJ0=
X-Gm-Gg: AZFdTZd2H66y6ydg/UaegXCyuiGVph9S3VcIyEbYdHJr5fD5jdr7SAtJUjfOhZPPN4b
	rMgoZUgPfbwheJFf+DtHqi7ayhZiXCLrQDVXmjlBn/Vc68t5sOErrN/Gx+nzbkcvh/h1k5is85V
	729Rdl/VZK9Rt/VQp/6UEALugExfdd05Lyy5OjFX8jX31y8/QBuNH4fQrjcWRxrDGOVhM3BHgDI
	JDg3iK7tW4RyqZx0y1UUrfrE61p4ysqdrjihLQX3MKZVnu+3guPCW3K8NnibjB01LQUYSimCYAY
	RyH3JJz2jvkwWF9ZygSW77xckBMaFJHwfZQbFXGn8Ldp+LOhhKm5osLWXNR0oOQs7gk8/E3T1B5
	5cGKif60QaMIhzAu8fC1c/qDGQwMm6EA9FEj5UsAPTVk/nJmkxyn3yhks90wo9p+FHZm0jMoLxq
	eCh/dvSGWL6dAHFqLjv4rOfFrCpMv1+zKd70ePiItmW+/TfuQbkoC4t+DsHPFHeNopcPDHklxQd
	e3WTYXxt5MlvEOpv4brXLbH1CbxaX0nPpS0tH1n5piiih6KVBDUH1p0aYNcUIXMEwOrXGfn169q
	PqJfbf0Dm13Y4VL0vjqVwTw7ClRt3enYD5BvUPp/fcvBgmE5tipCeeV9HcBzkQxWMIPawd2cZsW
	miHSyrA==
X-Received: by 2002:a05:6512:3408:b0:5bf:a66f:e5e with SMTP id 2adb3069b0e04-5c37aeb6296mr49416e87.0.1796259367482;
        Wed, 02 Dec 2026 16:56:07 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd04fdafsm9962646e87.61.2026.12.02.16.56.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:56:07 -0800 (PST)
Message-ID: <e0b911cd-2dd7-4177-b05a-48ff84206398@linaro.org>
Date: Thu, 3 Dec 2026 02:56:06 +0200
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
Subject: Re: [PATCH 3/3] scsi: ufs: core: Enter hibern8 before
 ufshcd_suspend() gates the clocks
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
References: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
 <20261202235113.1632498-4-vladimir.zapolskiy@linaro.org>
 <sashiko-outbox-246816@kernel.org>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <sashiko-outbox-246816@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 02:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] scsi: ufs: core: link state mismatch between vops suspend and
>    resume
> - [High] scsi: ufs: core: broken link state on hibern8 failure in
>    ufshcd_suspend()
> - [Medium] scsi: ufs: core: link state mismatch in
>    ufshcd_rpm_ok_for_spm()
> - [Medium] scsi: ufs: core: missing hibern8 rollback in ufshcd_suspend()
>    error path
> - [Low] scsi: ufs: core: Fixes tag cites 57d104c153d3 instead of
>    1ab27c9cf8b6
> --
> 
> commit 6a05a39d71fec3d3537f39c83c27329442fd5d45
> Author: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> 
>> scsi: ufs: core: Enter hibern8 before ufshcd_suspend() gates the clocks
>>
>> Hosts with UFSHCD_CAP_HIBERN8_WITH_CLK_GATING may gate their clocks only
>> with the link in hibern8, and if ufshcd_gate_work() complies to it,
>> ufshcd_suspend() does not, because with rpm_lvl 0 or 2 it turns the
>> clocks off under an active link. As a result no request then completes
>> after the next resume until the host is reset, and every access after
>> a runtime suspend stalls for 8 to 11 seconds.
>>
>> Put an active link into hibern8 first; the W-LUN resume exits it again.
>> If that fails, return -EBUSY to keep the host staying active without
>> a runtime PM error.
>>
>> Fixes: 57d104c153d3 ("ufs: add UFS power management support")
>> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> 
> [Severity: Low]
> 57d104c153d3 ("ufs: add UFS power management support") predates UFS clock
> gating and UFSHCD_CAP_HIBERN8_WITH_CLK_GATING.  Should the Fixes: tag cite
> 1ab27c9cf8b6 ("ufs: Add support for clock gating") instead?
> 
>> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
>> index eedd74d7dbddb..b96f8a5592b17 100644
>> --- a/drivers/ufs/core/ufshcd.c
>> +++ b/drivers/ufs/core/ufshcd.c
>> @@ -10809,6 +10809,13 @@ static int ufshcd_suspend(struct ufs_hba *hba)
>>   
>>   	if (!hba->is_powered)
>>   		return 0;
>> +
>> +	if (ufshcd_can_hibern8_during_gating(hba) &&
>> +	    ufshcd_is_link_active(hba)) {
>> +		if (ufshcd_uic_hibern8_enter(hba))
>> +			return -EBUSY;
> 
> [Severity: High]
> Can a failure in ufshcd_uic_hibern8_enter() here leave the link in
> UIC_LINK_BROKEN_STATE and cause the next W-LUN resume to fail?
> 
> Unlike __ufshcd_wl_suspend(), ufshcd_suspend() runs after the W-LUN has
> suspended and cleared hba->pm_op_in_progress to false.  When
> ufshcd_uic_hibern8_enter() fails with !hba->pm_op_in_progress,
> ufshcd_uic_pwr_ctrl() marks the link broken and schedules fatal error
> handling:
> 
> drivers/ufs/core/ufshcd.c:ufshcd_uic_pwr_ctrl() {
> 	...
> 	if (ret && !hba->pm_op_in_progress) {
> 		ufshcd_set_link_broken(hba);
> 		ufshcd_schedule_eh_work(hba);
> 	}
> 	...
> }
> 
> When __ufshcd_wl_resume() subsequently runs (either during system suspend
> rollback while eh_work is blocked on hba->host_sem, or from
> ufshcd_err_handling_prepare() -> ufshcd_rpm_get_sync() after runtime
> suspend returns -EBUSY), it only checks ufshcd_is_link_hibern8() and
> ufshcd_is_link_off(), skipping link recovery for UIC_LINK_BROKEN_STATE.
> At PM level 2, __ufshcd_wl_resume() then calls ufshcd_set_dev_pwr_mode()
> while hba->ufshcd_state is UFSHCD_STATE_EH_SCHEDULED_FATAL, and
> ufshcd_queuecommand() immediately fails the START_STOP_UNIT command with
> DID_BAD_TARGET.
> 
>> +		ufshcd_set_link_hibern8(hba);
>> +	}
> 
> [Severity: High]
> Does transitioning the link to Hibern8 in ufshcd_suspend() break link
> state symmetry between ufshcd_vops_suspend() and ufshcd_vops_resume()?
> 
> At PM levels 0 and 2, __ufshcd_wl_suspend() runs ufshcd_vops_suspend()
> while hba->uic_link_state is still UIC_LINK_ACTIVE_STATE, before
> ufshcd_suspend() enters Hibern8 and sets UIC_LINK_HIBERN8_STATE.  On
> resume, __ufshcd_wl_resume() runs ufshcd_vops_resume() before exiting
> Hibern8, so vops->resume() sees UIC_LINK_HIBERN8_STATE.
> 
> In drivers/ufs/host/ufs-exynos.c, exynos_ufs_suspend() and
> exynos_ufs_resume() both gate PHY power on !ufshcd_is_link_active(hba):
> 
> drivers/ufs/host/ufs-exynos.c:exynos_ufs_suspend() {
> 	...
> 	if (!ufshcd_is_link_active(hba))
> 		phy_power_off(ufs->phy);
> 
> 	return 0;
> }
> 
> drivers/ufs/host/ufs-exynos.c:exynos_ufs_resume() {
> 	...
> 	if (!ufshcd_is_link_active(hba))
> 		phy_power_on(ufs->phy);
> 
> 	return 0;
> }
> 
> exynos_ufs_suspend() skips phy_power_off(), while exynos_ufs_resume()
> calls phy_power_on(), leaking a ufs->phy->power_count reference on every
> suspend/resume cycle.  ufs_mtk_suspend() / ufs_mtk_resume() and
> ufs_qcom_suspend() have similar checks on ufshcd_is_link_hibern8() and
> ufshcd_is_link_active().
> 
> [Severity: Medium]
> Does setting hba->uic_link_state to UIC_LINK_HIBERN8_STATE at rpm_lvl 0
> or 2 also break ufshcd_rpm_ok_for_spm() during system suspend preparation?
> 
> drivers/ufs/core/ufshcd.c:ufshcd_rpm_ok_for_spm() {
> 	...
> 	link_state = ufs_get_pm_lvl_to_link_pwr_state(hba->spm_lvl);
> 	res = pm_runtime_suspended(dev) &&
> 	      hba->curr_dev_pwr_mode == dev_pwr_mode &&
> 	      hba->uic_link_state == link_state &&
> 	      !hba->dev_info.b_rpm_dev_flush_capable;
> 	...
> }
> 
> For PM levels 0 and 2, ufs_get_pm_lvl_to_link_pwr_state() returns
> UIC_LINK_ACTIVE_STATE.  If spm_lvl is 0 or 2, hba->uic_link_state is now
> UIC_LINK_HIBERN8_STATE, so ufshcd_rpm_ok_for_spm() returns false and
> __ufshcd_suspend_prepare() forces a runtime resume just to re-suspend into
> the same state.  Conversely, if spm_lvl is 1 or 3, hba->uic_link_state now
> matches UIC_LINK_HIBERN8_STATE and ufshcd_rpm_ok_for_spm() returns true,
> skipping system suspend even though __ufshcd_wl_suspend() and
> ufshcd_vops_suspend() only ran the active-link path.
> 
>>   	/*
>>   	 * Disable the host irq as host controller as there won't be any
>>   	 * host controller transaction expected till resume.
>>   	 */
>>   	ufshcd_disable_irq(hba);
>>   	ret = ufshcd_setup_clocks(hba, false);
>>   	if (ret) {
>>   		ufshcd_enable_irq(hba);
>>   		goto out;
>>   	}
> 
> [Severity: Medium]
> If ufshcd_setup_clocks(hba, false) fails here, does ufshcd_suspend()
> return an error while leaving the link in Hibern8 and hba->uic_link_state
> set to UIC_LINK_HIBERN8_STATE?  Also, returning -EBUSY directly when
> ufshcd_uic_hibern8_enter() fails bypasses the out: label and skips logging
> UFS_EVT_SUSPEND_ERR via ufshcd_update_evt_hist().
> 

The points seem to be valid, and, I believe, changes 2/3 and 3/3 should
be dropped from the series. Likely the root cause of the experienced
problem seen on SM8650 lies in the ufs_qcom_setup_clocks() function.

-- 
Best wishes,
Vladimir
