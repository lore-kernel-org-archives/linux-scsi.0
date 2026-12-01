Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153644;
	b=gTYYOuXvYkpmJ2cvG4aVYrUQj9kLUIVel6eqQhNrBgfVEPOW9yWB+xX571JJ3mhq3lzH
	 KBgvwhHsK4zZ/u2iY8jVkuHWpAGYKMHRUU9JsOjhHKs+vOyGO2N3B0rr2exfU9gdcJUd9
	 jWE+iUHJ2c4XTZzPRlx4UY27a7oCUm5zZsGHpojFPSR3Tk8iS7VVWXJ8uE0iI3innNvhY
	 ErhiTNX/93c3G9pJazS+BA2GJJ3LUPXplGX5hdy77GtXeOJWcD2rveanRhz2kxJOJICXs
	 +uhouf58IfHTTlQRB0IYkTMiBrrgMIkTTOdXe6dSqAh39nRr+N6Ja/efiXO0qGm3lQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7/yiGvoe/WSGUWmM4eJMN8nNMztXrZQcT99wF0plj1c=;
	b=RTu1zeAM0MTSxzTqKxCbDLmgpKY2ULLRPJ3AbG66EZedX97HcjYaIjpW5OIy5dCusa5H
	 LNu5bgKdp/tCNFnkV6yuZVvp30f9LVy/QvGjl2oXNWGBnugBknagklpdN5T7iJ19jXu8j
	 3IhdChbv/UGRUVxTiG7oDkh8D0rGNlcXdYZs6caTNXYcJcV5BVeeMGJ/plaWgVehFokF4
	 /kv/Rd/xGKVXrfq5BoxbEwKsOGY8V8v67YP1UrAa/QEujU8KwxV7XzmoVFAECms7wukUZ
	 pKvDvOgZWpRWwRp8PupM9MlXnhl8IsD10Fn1OmBJWAcRvJHdYeqRvsIZ28y2pMth/qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rac7PBLB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02FC606A322
	for <linux-scsi@vger.kernel.org>; Tue,  1 Dec 2026 19:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rac7PBLB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492690dd5daso9457350f8f.1
        for <linux-scsi@vger.kernel.org>; Tue, 01 Dec 2026 11:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153642; x=1796758442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/yiGvoe/WSGUWmM4eJMN8nNMztXrZQcT99wF0plj1c=;
        b=rac7PBLBsrhQMBAfdXMYVe1Q8aZU7DZktzwcaX3Zdhmy72fwEC3zn8yJM8RyLtofsW
         Bv0dAttTQv2z5WlysnosZwtv3BCBodPVtdDY54KCGLQpnb0LSkCzcorIDFInkxsvtp+c
         MLR69BP/RXjxvbP82g3uWlov9fc7La9X1GtqcgQavT8bD/DaHNEPrNk//jGXzX1pTTS9
         GQgTxAaDpe3ix+2g07J5sz5mafJ5B8IWD8JtlTAnhLYGjimhEQViQf4G8RQRcpYM7vdR
         6xTmnOMW0elXaQOAe5LojZGshrHoTX2sy8xQYqeAtR1duJJznVRikfgE2Bv0tOv9lSEQ
         duLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153642; x=1796758442;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/yiGvoe/WSGUWmM4eJMN8nNMztXrZQcT99wF0plj1c=;
        b=FEQuPbYzd9gTq9h9g+O8Z77ZjA+S8nyGmG1iH1rhqDP6NEdwCKKiMGwnCAjmGfSxqu
         Lt0KIMppSUz3Ridkj77kwyAKZ3TpOjouuRHsL3i7a8UVNEYJX8sWayZd5YKNMOdVpHJ7
         qbXY6zqp/eB9t3EqzbSCLosBQgK+Tp9GFZvamjnZl0cRLhMdWGT/RUM4Hskadn0AIzHz
         4Bm+kO7FdHA95MNaVEHFyCZw8V+8qtuFNlUXaU/H2e8at66dKOcO4plZFDtI8vQIJexE
         Y5CLvImN93e4TAUtqhCa0NHMn+4XYlQ9Zdq6JD4lsBiKb+AG5Iwf8wxAG4/r+kl1jqiY
         sA1A==
X-Gm-Message-State: APuU4Z/FqxA/8Sttut6y7tY7AJGgiigWGzV3LBypnfQEg721Pp8/oShh
	JgZa3yzgkm2f4VbcdMVEeRmQyKlSvxt2z/XCxXPhxe1emj2MKxa0/+6S+4PmjQ==
X-Gm-Gg: AZFdTZe6ATkzuhdLsP5w1vdBCMKdiYPxJKfL8++inQSpxObszvAyxPCfzPsIA3K7CUi
	PNDLLZWnaoCwc3GRg40woY+m2z6XDH+VlLxy1KRj7uyreDiegvXcvg8Hn/R2xncgebQ0JUlnHI7
	L9hZroW4z/3Kpql3pd2JUPwwH82VR58rxzre7hkguaP//ymQ6KiixQAKab6LFhp4pG2vuLfBFH8
	rQvkIYu6YNxlpVCILcN+oAKfAnagG0v25gfU5an7pPUAtl1t5nzaP4FHtFbPZBrrT6WwDlyQ0tB
	Qg/IXAcEvlQ4aaYTos7kus74EylD419bhAf6IHbaNWTE1au9lFF57hoAMkuTxDlq3AO/J+pfDyq
	/Zklq7ke1618XLDRuToUrweUISgo6pi0bh+Bnz4RpcrX0DLXpXqmQXp/B2yw4wgTiCfFkaLg23e
	HnpBhXBdcoNaScvNimaUW7aDNfkg1VaeWuuyr5PEggHCtyPYY74Nm2bBdU3EB3VdK1h+OQUnH7G
	dl2u6cqXg1hpWyhIGhzAaHtdISwscxgCI89KG17hUUc/Qsf+7igyQPBdoQ6+8E5LVIKFeHlniyl
	jD8M3fzeUMDj9epzp/0EhaOMimVrBUU1ude16PWzGQ/xgX3tl3RrKLw1uLud6+FhI8FS1udDL9P
	F
X-Received: by 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bb8881e969mr736687695e9.28.1796153642014;
        Tue, 01 Dec 2026 11:34:02 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e03:5f00:ff3d:5e0f:31b3:cce? ([2a02:810d:7e03:5f00:ff3d:5e0f:31b3:cce])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm72412194f8f.10.2026.12.01.11.33.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:34:01 -0800 (PST)
Message-ID: <b58202d8-8030-48e5-a8aa-3fbedc4c85aa@gmail.com>
Date: Tue, 1 Dec 2026 20:33:59 +0100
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
Subject: Re: [PATCH v2 1/1] tcmu: Fix inode use-after-free in global data
 block pool
To: Tao Zou <zoutao@linux.alibaba.com>, "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
References: <20261127023346.37933-1-zoutao@linux.alibaba.com>
 <20261128132934.11219-1-zoutao@linux.alibaba.com>
 <20261128132934.11219-2-zoutao@linux.alibaba.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <20261128132934.11219-2-zoutao@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/11/2026 14:29, Tao Zou wrote:
> tcmu_open() stores the character device inode in udev->inode, but
> tcmu_release() does not clear it.  If tcmu-runner exits while the LIO
> configuration remains, delayed global data-block reclaim can later
> dereference the stale inode in unmap_mapping_range() after the VFS has
> freed it.
>
> The open file and its VMAs already keep the inode alive while mappings
> exist, so no additional inode reference is needed.  Protect the pointer
> with cmdr_lock, clear it in tcmu_release(), and skip only the mapping
> invalidation after the final close.  Block reclamation still runs.
>
> Fixes: b6df4b79a551 ("tcmu: Add global data block pool support")
> Signed-off-by: Tao Zou <zoutao@linux.alibaba.com>
> ---
>   drivers/target/target_core_user.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
>
> Changes in v2:
> - Drop the extra inode reference, which did not pin the mount or
>    sb->s_active and could leave a busy inode during filesystem unmount.
> - Clear udev->inode in tcmu_release() and skip only mapping invalidation
>    after the final close; block reclamation still runs.
> - Test the original reproducer and a separate tmpfs unmount, reopen,
>    delayed reclaim and device destruction scenario.
>
> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
> index 80da90a..481b16f 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -1959,7 +1959,9 @@ static int tcmu_open(struct uio_info *info, struct inode *inode)
>   	if (test_and_set_bit(TCMU_DEV_BIT_OPEN, &udev->flags))
>   		return -EBUSY;
>   
> +	mutex_lock(&udev->cmdr_lock);
>   	udev->inode = inode;
> +	mutex_unlock(&udev->cmdr_lock);
>   
>   	pr_debug("open\n");
>   
> @@ -2000,6 +2002,7 @@ static int tcmu_release(struct uio_info *info, struct inode *inode)
>   	if (freed && list_empty(&udev->tmr_queue))
>   		run_qfull_queue(udev, false);
>   
> +	udev->inode = NULL;
>   	mutex_unlock(&udev->cmdr_lock);
>   
>   	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
> @@ -3255,7 +3258,9 @@ static void find_free_blocks(void)
>   
>   		/* Here will truncate the data area from off */
>   		off = udev->data_off + (loff_t)start * udev->data_blk_size;
> -		unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
> +		/* All VMAs are closed before the last fput calls tcmu_release(). */
> +		if (udev->inode)
> +			unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
>   
>   		mutex_unlock(&udev->cmdr_lock);
>   

Hi Zou,

thank you for this bug report, the analysis and intense testing.
I'm still wondering why we didn't see crashes in the past. Probably 
block reclamation isn't used very much.

V2 of the patch looks very good, thank you.

Reviewed-by: Bodo Stroesser <bostroesser@gmail.com>

Regards,
Bodo Stroesser



