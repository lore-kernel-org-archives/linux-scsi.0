Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454478;
	b=wBq+z0q0VUet9v6SG3iM/juPlG1fmryfZXEABiGijjZfH+QZ2LCCtuNL4FQDhC5vQ63h
	 aSW0oGJIVvz+Vfend/W/qTgw2bBURifStmDHhofni0Z32cVLLNHbitCmxheSJaJIsSfbw
	 9f7ElKDSicHmPQ4gt5fgtRcFVE82Pf6yAN/WE2KUlIaaQhYvb3Dhh4qgSI0UGRt06KWfJ
	 1QcLq/lb21sjJIESR4NONZOTZtgo6xGEOiypbsVpUcK8K7TiU6TCMJPqsqtA4Q7GHgK/Y
	 G2+2145gxQDIsqK6Y6tncKH+nL6FFbDZbyxu9MdjIOYQtlBxKaiLou8r6EXgp4pBTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ligAomHXnAZQ3ZAFC5J5yPCVIxP87VNdO170CxVIng0=;
	b=dRIRU8RTYkn54g5MCPzKNc/f/u5Ds7aKkocqiOkz2VUQLx7aUJ/m597sYXdMGlWAPOs/
	 0mOTH5edqB+n4XzntbRTkd0VxO/kGfZb6vkyMm5Ymyh/V1LTo52E+NoCYhzG2j+OnIJS4
	 h/pXPY8O4Ijxw+HYx1PklGykgalpQyB9wWYgh0oVG0sx2dW31ungbxMXwZHGCa9XQ5Obg
	 vJpEuEIhCHw031oW9qLbW3NWwTtpOWzEPJPAeTYJGnnSEARW6cXkImhaXTd2wTRDffmRe
	 IOFMWskiUhwl+JYE6zU5tECaqxKCrVgky+UGqe7Y82WThv3Y8W3KnBPuljqKxpDVXZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unHwvqF+;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ED0606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 10:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ED0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unHwvqF+
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso1472729f8f.3
        for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 02:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454476; x=1799059276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ligAomHXnAZQ3ZAFC5J5yPCVIxP87VNdO170CxVIng0=;
        b=unHwvqF+f532bz1QB7L4xoHJE9UHyoTGyMYgeOEtE4D2PAjw0WyhwC1/0qTsiGIhpy
         612Snu3cq564/h3pFnOTh7IY5LMi2SQzAqafQS6QGK6xE3eSXxY4mVij2CRqzbhgkI/X
         keoewsA0YRf7sIdNlSuvNn7xBfQ53z+9GrXADCeoUmW1USd71l7AEH75FQcoD6A5T6z/
         e+fl/KzEuzwez0yXllU7vA8RytIuIKfhaICWtwu46a14OdgKVjmpiBOrrgHu8OE5As3v
         B/iKBsydT4L4/5eNPNgyVC5cz2jf6uqxuf5/RwhlxR5CtEYLc/YAJuYqR0EUdwZ4jVCi
         Nc6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454476; x=1799059276;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ligAomHXnAZQ3ZAFC5J5yPCVIxP87VNdO170CxVIng0=;
        b=SfuDSIV5RsKgb19nS1tfSQWuK+J5xu/ObxYhOre/BZAw0FIBwaH2w/6XfCqlwZ4HGt
         HAZy3uWnOTAQ+rWBCjOQ/Z+/wBrACgPcQYiF7gUirrCg+yIclQq9huDn+8tguwWwQs1X
         azBwbl6ns0TWmhpoldbiZK+jPCKKZdiKVZ70zfYfOP/iSzkqs72aQy73dceFHy0OKsV7
         rkXUZuq0gL5B39nDGhELCYs3Ono7lfMbk7eeIYoftpN+k+w0s3GUeEZZ1Pw+9TAzIh/U
         HSgFCEw0e6+vUEIojEJwV+KWir3ZmUFPyJHPUTvxy03YA3bay1Uh1eCPZ8yEfdGVl7tA
         KAFg==
X-Gm-Message-State: AB4q+uG/2OmuHdMLM9B7cZlZ0LAByOXzXchiTFO8QSt4KPzmag39d+bS
	BYxfa36Tfm8iPg/ihcZoR7ITHqABwwLX+1CuJgSfpwoQvqdZElFyXg3X
X-Gm-Gg: AZFdTZdxNQkQVAEm/UkrJex0UJuSPjlpRtzJLoSoS3wHFTkI6P9m/5hGhPT8e0vTyJV
	5+kL6GpjspMh606Xgf2MdUI4paQuAucVU5idiPv5Wm7M+MuhE+iwRlxGbuZPhWGQZ80NEhrfJP+
	kCbdliIog/TZ7XmS2m3aPXP+r9hgP2CqCCxhFaJ9VXlTbbzQ389rwGNkgX4SO5Usj7QGBFAwoSF
	Q5XxIlqstGuBHEFdvaynYYnKg4B5iIL/H2I+VdZu6zh3neNH+q6ECuL90yunqbFQVUnbv8oL332
	H1lrMtk2W4uRtI11PFfxPLmCalJS4bwX1U8XR4xFLcSqbZZXBdH4ok7k382cnnLPccWcG/VC53u
	OGo7AH8qNaB1c1gaj7wATH9JQfGBUSUvmw/LzXulfMgs27jmRn6fD3MHNls54r+jZxkd39/jb4a
	YHLpE/zAB8GTP9BcJek1UuPI5bjwm32P5EYrQHOFocefLgdAIMARRLda7qchZupeC9salnvjX4i
	lDRyr9sMYmFGAtRTgBl6dDzIZqz3wCu6PXPiotXVCK9RNJOh39TGvUBJA0adk6rYEfre7l7ePqA
	HZoJQhHdAaKz3mA8TzRJ3IWRZ8mk1qFQXUgjWg8DYpaZJ6JBStMWP8higI+wW7ueq5cKIRoSbm9
	GLrUuL6q5sJ/Q0IIiW2gmZb2Kww==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr291764705e9.9.1798454476029;
        Mon, 28 Dec 2026 02:41:16 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e06:8500:c8f7:37c1:fae4:4013? ([2a02:810d:7e06:8500:c8f7:37c1:fae4:4013])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm710771985e9.6.2026.12.28.02.41.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:41:15 -0800 (PST)
Message-ID: <59657f1a-af27-46ed-8f15-c4e7ea849b9a@gmail.com>
Date: Mon, 28 Dec 2026 11:41:14 +0100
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
Subject: Re: [PATCH] scsi: target: tcmu: Fix kernel address leak via UIO sysfs
To: Zhengchuan Liang <zcliangcn@gmail.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 Andy Grover <agrover@redhat.com>, Nicholas Bellinger <nab@linux-iscsi.org>,
 stable@vger.kernel.org
References: <20261213231519.1506827-1-zcliangcn@gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <20261213231519.1506827-1-zcliangcn@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 14/12/2026 00:15, Zhengchuan Liang wrote:

> TCMU copies the mailbox pointer returned by vzalloc() to
> uio_info.mem[0].addr. UIO exposes this value through the world-readable
> maps/map0/addr sysfs attribute, leaking a live kernel virtual address
> after a TCMU device is configured.
>
> This copy is unnecessary. TCMU handles mmap faults itself and already
> keeps the pointer in udev->mb_addr. Use that pointer in tcmu_vma_fault()
> and remove the assignment to mem[0].addr, which remains zero-initialized.
>
> UIO uses only the address's page offset bits for its mmap length check.
> Since vzalloc() returns a page-aligned address, zero preserves the mapping
> behavior.
>
> Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
> ---
>   drivers/target/target_core_user.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
> index 481b16f3e61e..6348a5ef0457 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -1892,7 +1892,6 @@ static void tcmu_vma_close(struct vm_area_struct *vma)
>   static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
>   {
>   	struct tcmu_dev *udev = vmf->vma->vm_private_data;
> -	struct uio_info *info = &udev->uio_info;
>   	struct page *page;
>   	unsigned long offset;
>   	void *addr;
> @@ -1910,7 +1909,7 @@ static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
>   
>   	if (offset < udev->data_off) {
>   		/* For the vmalloc()ed cmd area pages */
> -		addr = (void *)(unsigned long)info->mem[mi].addr + offset;
> +		addr = (void *)udev->mb_addr + offset;
>   		page = vmalloc_to_page(addr);
>   		get_page(page);
>   	} else {
> @@ -2258,7 +2257,6 @@ static int tcmu_configure_device(struct se_device *dev)
>   	info->version = __stringify(TCMU_MAILBOX_VERSION);
>   
>   	info->mem[0].name = "tcm-user command & data buffer";
> -	info->mem[0].addr = (phys_addr_t)(uintptr_t)udev->mb_addr;
>   	info->mem[0].size = data_size + udev->cmdr_size + CMDR_OFF;
>   	info->mem[0].memtype = UIO_MEM_NONE;
>   

Reviewed-by: Bodo Stroesser <bostroesser@gmail.com>

Thank you.

Regards,
Bodo Stroesser

