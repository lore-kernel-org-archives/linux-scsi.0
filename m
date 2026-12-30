Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657937;
	b=nkvvP6OANkzfy7EtpBdXfoZnYJZCnSRD7GVyh81FUPnc+jib4OWm6BlCPokpIDXbHXIa
	 LYpvMPD14wPetYWLiv6fImSud1wPmKpjx1LrTgcnRUIxXa3KT5ZD92QBKL0gAooBL9oL2
	 XvhZwSHM+t8rG9QJckDJ9iIsvkTgEGxV0FE2pyF4I9W8nW8Klv0iO8rhhX4kS25qpXTEl
	 geZgC8AMIYvDZ1mt7U5C6RLT6bCzxGjx1CVs6wjy+tdMi8+xOSA/o5yfyUYvU9NjaA5tJ
	 I3lyS/XzVwgOFWFcEsaNspoiAwYPSVY1EIJPZO4NHUm4RNxcPwW1Ug+eMqyASxeufqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
	b=w7fV615EMoBgQNxZ5HRTQc/L4QqxhS9p6lkHccmeaihAoQxU9L3yzz1AVR7cjL8hXQos
	 V6wNfoCKCJnWIqSi6Itcn5mlhSL/CI/QfT/i0WU5tizecr6jNSJBPjHvzfbFopZZ5cuY/
	 oGGfR+3q/168rnXdnN+5pyvTRt+JNT7CMxk/Dxutctq9cjuYEiYn4AGDlUfzUV3sIjjY/
	 rCM3GBoYXFvyAVK5q1mkp6u8royyCCS0X2o559qkKHcFm/C0R6B+G97vl8sAMbtrA2HH+
	 Kzau9b4f+ITASWkPlCvoE8/tGEa4BU7k8HO7DakIvBnzSuIf4V3/zl8OlIvt9YapytA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH60zhtE;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B80606A685
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 19:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B80606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH60zhtE
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso5411003f8f.3
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 11:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798657935; x=1799262735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
        b=IH60zhtE+vJywn/Wh82KUowNGWGyi3VkHeLiJW2TQ9cC2pO9OaULhZHi7eqVy7cwcH
         JGEuTCU6lNaM9g9EbkpEkeL3hPb/wgPsVOA/MmCw6xn8SXpKL/BU9V9X3x5Q7Rb30A2j
         Vb/lJ/ghhtpgKEvdoIaO4rdfEdypokIP8hB/nAUZdKDd22dMFxkokkyWjYBE6EFzZIx9
         v+RGfEmO7dj7xUPOMyBFB5Bzat06/FyummqrwZwFAe+SSWhDbAhxmv6GPgaPZGvnbMqd
         wnPhp/99NfBj9b1DPBTW7wPss4QI50w3z0/8rQrrREsR6W2xpCBzrJRfkOsZtChA70if
         saWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657935; x=1799262735;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
        b=enEQA4n9MnadjXywKa9Lv/A/QStBfCCBN/qkaNQIHucFW4WBnjREkL/ep5Xy1catFO
         tbXKOZYsmMb198RrC5Ob4E/JkLcn9qwUWZI0c3g64Ip7RY4XeLGrAym672c+wGTkUjhm
         1F56WAn5T0Bd+rLJSV/XRSm8OBRFgW8ao7dEbcJG1pPgfR7HpBvoqiNmDUjjO26KOSnv
         28eQjdqqNs9+1qpiZ4fw6nCfEDnTJBmcZuGA9NlW7WH67Kupt4Sk4C8cUYGbRsIsJoia
         GcMZjs0qVB9yn6fPQM2SErpVdMTXdnP/sSPxWhdN1Uv7MmscIWs7+Y+J55EuDd887yUI
         ki3g==
X-Gm-Message-State: AB4q+uHnxQ8fX62LJP8FEqF7FT71q6BsWtqODxDF99gW6kCUCU8ZM/ig
	Sv/UzQ0Lhg4mKi6GtSExn3MEU6k7m4NB42K9DQNr0rnsMdUaXgUg6JUK
X-Gm-Gg: AZFdTZf0Z3MgZCqPdS/OSTwhsSB0FwE9G3x0f75wWsNnyyMmQLXgPOKT3WLqQ22P2ST
	4PDADhbUXvLoDm+gsmd7vt8fMQ2N5IpcWRmB3SbDe5TEVCSe8cgYY9rSYHiG5/gXdnYw5VYQ6F4
	aiwcBKraJfefngiDPhKcTE4jAinIGmyiw7kIGNmOsN+cprhjw2ZryATa/qJ7+hxMuXy+imshmuM
	h/A1zDku7LWJrohciEw6BBgiygOcYX+sSkUCPvtX7VEQfW4/sDPWr6y/n4FFzHsDSm+HUPcYW7K
	eKRmoDqW9VFsbkOW61ZRLuFDz75gv0G3SrmZC11X2WVNNKDCTgww5Ehs3f5vJ+6A5tl9oSw393C
	ZuPxGwFY2e1njo/D5e9FnMCgSQvxlYE0G45YDT/OO74xrJMrloDc2haNWkS78jhzPw3oZcZgx7D
	Qx832a9VZiPls7PDShbu4sBuFZXcEAZ6GBO8z3gh8VPh9X3DxWCjEb+c7mkJJQmCXtysFBEfRNB
	Y2lYGpoeevUJrNAogkF/iPbNaBgFcxeQyK9XaENcN7V2Ov5FXq9z+cTxL3jmD/87wOoPJnQZ5mg
	ysAg3rtA+jLp7sOo7981IQwPNVFxwhKqKklUJ2q8eO5oNWZckw0Tht7cxsfIYX4vTmGk0VRbqSb
	rYZlRLlUhupeaYq89na6+udToJi5XSHXkwiBHtY6qxq89e/U=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr436621395e9.28.1798657934847;
        Wed, 30 Dec 2026 11:12:14 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e08:8800:e4c4:7fd4:ae00:4773? ([2a02:810d:7e08:8800:e4c4:7fd4:ae00:4773])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1074220795e9.2.2026.12.30.11.12.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 11:12:14 -0800 (PST)
Message-ID: <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
Date: Wed, 30 Dec 2026 20:12:12 +0100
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
Subject: Re: [PATCH v2] scsi: target: tcmu: defer ring free on configure
 failure
To: luob87709@gmail.com, "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224040801.486-1-luob87709@gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <20261224040801.486-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bin Luo,

thank you for finding this issue.

While your patch AFAICS fixes the bug in tcmu, we still can end up with 
a userspace process holding fd and mapping to an already unregistered 
uio device, blocking further attempts to configure tcmu again.

I'm wondering whether we better should wait in tcmu_open while 
tcmu_configure_device has not succeeded yet and then check in tcmu_open, 
whether configure was successful?
Therefore in tcmu_configure_device we could acquire udev->cmdr_lock 
before calling uio_register_device and release it after having checked 
the result of tcmu_send_dev_add_event, resetting e.g. mb_addr in case of 
error.
In tcmu_open while holding udev->cmdr_lock we can check for successful 
configuration (e.g. mb_addr is set). If the check fails, return -ENODEV 
and thus refuse the open.

Best regards,
Bodo Stroesser


On 24/12/2026 05:08, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
>
> In tcmu_configure_device(), uio_register_device() exposes the UIO device
> before tcmu_send_dev_add_event() waits for userspace to handle
> TCMU_CMD_ADDED_DEVICE. Userspace can open and mmap the UIO device during
> this window, taking a reference on udev->kref via tcmu_vma_mapped().
>
> If tcmu_send_dev_add_event() then fails, the err_netlink path unregisters
> the UIO device and immediately calls vfree(udev->mb_addr) even though an
> active VMA still holds udev->kref. Unregistering UIO does not revoke
> existing VMAs, so a subsequent page fault in tcmu_vma_fault() calls
> vmalloc_to_page() on the freed mb_addr, gets NULL, and crashes in
> get_page(NULL). Skipping tcmu_release() after UIO unregistration also
> leaves udev->inode stale and TCMU_DEV_BIT_OPEN set.
>
> Unregister the UIO device before dropping the configure reference, clear
> udev->inode and TCMU_DEV_BIT_OPEN, and skip vfree(udev->mb_addr) when
> kref_read(&udev->kref) > 1 so active VMAs remain valid until unmapped
> (freed via tcmu_dev_kref_release() or on a subsequent configure). Keep
> freeing udev->data_bitmap (under udev->cmdr_lock) and info->name on
> err_netlink so configfs parameter updates continue to work once configure
> fails. Serialize tcmu_configure_device() with a TCMU_DEV_BIT_CONFIGURED
> flag to prevent concurrent enable writes from racing on udev->mb_addr
> cleanup or double-configuring the device, and return -EBUSY while an old
> VMA still holds a reference.
>
> Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
> Changes in v2:
> - Only defer vfree(udev->mb_addr) when kref_read(&udev->kref) > 1; still
>    free udev->data_bitmap and info->name on err_netlink so configfs
>    parameter updates (max_data_area_mb, data_pages_per_blk,
>    cmd_ring_size_mb) remain allowed after a failed configure.
> - Serialize tcmu_configure_device() with TCMU_DEV_BIT_CONFIGURED
>    (test_and_set_bit_lock / clear_bit_unlock) so concurrent enable writes
>    cannot race on kref checks or vfree(udev->mb_addr).
> - Update Fixes tag to 7c9e7a6fe11c ("target: Add a user-passthrough backstore").
> - Fix Signed-off-by capitalization to Bin Luo.
>
>   drivers/target/target_core_user.c | 44 +++++++++++++++++++++++++++++--
>   1 file changed, 42 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
> index 481b16f..4c5af81 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -123,6 +123,7 @@ struct tcmu_dev {
>   #define TCMU_DEV_BIT_BLOCKED 2
>   #define TCMU_DEV_BIT_TMR_NOTIFY 3
>   #define TCMU_DEV_BIT_PLUGGED 4
> +#define TCMU_DEV_BIT_CONFIGURED 5
>   	unsigned long flags;
>   
>   	struct uio_info uio_info;
> @@ -2214,9 +2215,30 @@ static int tcmu_configure_device(struct se_device *dev)
>   	size_t data_size;
>   	int ret = 0;
>   
> +	if (test_and_set_bit_lock(TCMU_DEV_BIT_CONFIGURED, &udev->flags))
> +		return -EBUSY;
> +
> +	/*
> +	 * If a previous configure attempt failed while userspace still held a
> +	 * mapping, defer re-enabling until all VMAs have been released.
> +	 */
> +	if (kref_read(&udev->kref) > 1) {
> +		ret = -EBUSY;
> +		goto err_configured;
> +	}
> +
> +	/*
> +	 * Pair with the release semantics of kref_put() in tcmu_vma_close()
> +	 * before freeing the ring buffer kept alive from a prior failed
> +	 * configure.
> +	 */
> +	smp_acquire__after_ctrl_dep();
> +	vfree(udev->mb_addr);
> +	udev->mb_addr = NULL;
> +
>   	ret = tcmu_update_uio_info(udev);
>   	if (ret)
> -		return ret;
> +		goto err_configured;
>   
>   	info = &udev->uio_info;
>   
> @@ -2306,17 +2328,34 @@ static int tcmu_configure_device(struct se_device *dev)
>   	return 0;
>   
>   err_netlink:
> -	kref_put(&udev->kref, tcmu_dev_kref_release);
>   	uio_unregister_device(&udev->uio_info);
> +	mutex_lock(&udev->cmdr_lock);
> +	udev->inode = NULL;
> +	mutex_unlock(&udev->cmdr_lock);
> +	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
> +	kref_put(&udev->kref, tcmu_dev_kref_release);
> +	/*
> +	 * Userspace may still hold an mmap VMA referencing udev->mb_addr.
> +	 * Keep the ring buffer alive until the last VMA closes (freed via
> +	 * tcmu_dev_kref_release() or on a subsequent configure), while still
> +	 * freeing data_bitmap and info->name so configfs updates keep working.
> +	 */
> +	if (kref_read(&udev->kref) > 1)
> +		goto err_vzalloc;
> +	smp_acquire__after_ctrl_dep();
>   err_register:
>   	vfree(udev->mb_addr);
>   	udev->mb_addr = NULL;
>   err_vzalloc:
> +	mutex_lock(&udev->cmdr_lock);
>   	bitmap_free(udev->data_bitmap);
>   	udev->data_bitmap = NULL;
> +	mutex_unlock(&udev->cmdr_lock);
>   err_bitmap_alloc:
>   	kfree(info->name);
>   	info->name = NULL;
> +err_configured:
> +	clear_bit_unlock(TCMU_DEV_BIT_CONFIGURED, &udev->flags);
>   
>   	return ret;
>   }
> @@ -2346,6 +2385,7 @@ static void tcmu_destroy_device(struct se_device *dev)
>   
>   	/* release ref from configure */
>   	kref_put(&udev->kref, tcmu_dev_kref_release);
> +	clear_bit_unlock(TCMU_DEV_BIT_CONFIGURED, &udev->flags);
>   }
>   
>   static void tcmu_unblock_dev(struct tcmu_dev *udev)
