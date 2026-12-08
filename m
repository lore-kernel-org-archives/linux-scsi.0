Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715905;
	b=sd2EorM/ZUez7H6Pia3CiLnPdOWi9k1xYgJBdhPMYUamWnyCAbAxuO33dCoDkhmNqq11
	 9knUGhyUO7BULWh8OOBa0/tOi/upNYI7zm7vH21sIUtVAhNiI10LKFE5wuRfeg/CqxeA5
	 xrpTb5Hdu9Jpovj4xxEoZ8LlGBdT9FYoQ1pgv9prF5kmDHwlemzstMENMcTz5XijYR+xD
	 cGXDXT2MEP4ZNFViLx2UiFsl0/OI4t7d2azZpiqj2Hhy9oDRZhsZXcS2XPtl42hcLNpvN
	 gzSjXU4ej2UE9j0PvFssPjVcxdYHpTspVEv8ESbuZgsMsdZY77k9BzHT3JDCTvcOY2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mCJ/Rwzi2PAYsweS9Ndn+6XkCw4rhdC3/IYgyt5Tz5w=;
	b=wAAxF9dUDzI2rHXwN5nkOAvftvF6qOO8f9JzQIEt17JjCk/buM03TVh0zH+8+urPLl2p
	 8M8CP5wHQFYKUruXDHM1TuAHOnjmOg8u0xImAAtrbqvXcZmqnH4qkNI2bSbeC/tu6ZztE
	 cq5Jj0EBnHWnfDoKN0+oERtSFBLZTErslQzsxquIeLxCxYU195O+hgwj2fcy7Mw43l5QB
	 XjACJGcuxDLA/sl/hQBwuj9s3Y39hsl1I/mbe7c8ulKc/fEybplmKXp9gOzClOYrpEqTn
	 A8LyJsnJ27YLIK72Mf6qnZ7ooYR9AXgYDD3RSzqAtHwzv6P3G8k/K4X9MTqKN4yb38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ck7rFaF8;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F87C606A334
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 07:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F87C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ck7rFaF8
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2284932f8f.1
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 23:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796715903; x=1797320703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mCJ/Rwzi2PAYsweS9Ndn+6XkCw4rhdC3/IYgyt5Tz5w=;
        b=Ck7rFaF8LDXsGXLMrufByloOEDWlrhFHOBW3QeIGydXLaxKyZw/S47457iHVyMC2KK
         WFDI++yXyN/bd51cPHpsji/VZANiFW34F42LgyKht4oqqDFFajKsfFolZ/fhgbB3W45g
         XvLnVO5ks8TkZ8dYvHsDvE8+Cj+BroDNc3b8IlvPUig1MYoxvZDNqDZDIR3cZgBm2zPZ
         Rm49WmY8sB5jZsElL0iRYSQPG491HYKPZbU5+D52Ae0BY1sZwCvYZOdcToqCe+/nBxj+
         EX7vCr6836i8DZGB7nMhT7B8dDXql/+epx19/U+FkBNfjV2FlxX0r3XToeZ9H5i8oEn0
         CLaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715903; x=1797320703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mCJ/Rwzi2PAYsweS9Ndn+6XkCw4rhdC3/IYgyt5Tz5w=;
        b=uRqMQ8/jx6suSFk10DWXM2jZ14L+HOvXwf5eMzS0UBL3i10eNv74zhKortOSUOy2g1
         CpyplECKA6TbdhrUXDKE2tiuMN0PHWYH0q4nwFp0iz53mMRw788i1Hi65R5hNRrbX1vB
         dLWl78GMqfdsVC6vXK8JH/9OiyH7GdNQpWyCcpNVyfBppSBDhGxb8wfvIELMvQlL8Fxx
         1iiv02ePUKd6woFx2BRTDo4DkKd4lgvNYlucYm+y8apvquDAn7GlzOrw76CTyYdewX2H
         g8i4jjKtjiU0VhlJI/+oNUbNWQjHcK/K0tXofMVf45H+bMm8loB4KEr2g2F3WhQ4gJMf
         h/Ug==
X-Gm-Message-State: AB4q+uFtydsdyudqbBeFAoRnKY/lYLOB6664yXkE1HXmnC5VnVQdh7pM
	o1nFs9ErRstroi2/0Bx2aO8qq1fs+ceeG0bmMdPYw4L2/9NbWPKViNADCgrxiw27kJo=
X-Gm-Gg: AZFdTZeURYqgpyPH5ejMWIHv0/SnccQPr/uRUtnYkopeHfowXyWfz6UD/c0UIYpy9TI
	0CrfGHtMTW0Vms82IbZfU9uwJt9BEO0bfwKWPm7dXPvhDrGXpC0BwUl0g70hq2M5YrVUD6f7IQd
	iSsROptiIvLoBsBM9T113g3eAHhGKoFseda9bBbvKmoxUkTqS08L/MNMnRJGmGb/y+oFUB/3LPX
	WxXqV4abUVgu5QP3Shh3SVrgaajgmZ3fesSuzz8raEJmQ1ENdFwVnI+jgtUDYEBp0YFJ8TV0WVQ
	lzNQc78iKjpNWIwvPbB/IGrPiZRa70wGD29x185ho7hQpeEa8n8Ctmk4LrONs6P8w3nMjWoybXY
	0wn1V8DCL5WluIROSNUZlZSIvUig/t77tVA7EBgxIBfm3bsYZ4IB6aFfjaG9LKI4J9+8nCpeq8K
	uMzfpn7DLuF53PN8MEnHZO93iqi4d8+WhV875NDK0JvszUstlZtc4u+Uuj+S+cVBwbaOSAX0zgs
	95hZZV+VjqhFb+Io+babuJNjCJ3YWcpkVGK5FzGk3KUyrqm/38m/pw/YOvrkqloDbyevyYcojEe
	vr57fN/BlRvT9pyR/FZOnKpB3EpOcPvjsRLmhA0nelqAPSXIuGlau0ivY1SwN6dDTrpShA8Xvp1
	IrbHI8XA=
X-Received: by 2002:a5d:5d08:0:b0:492:b5d9:feb9 with SMTP id ffacd0b85a97d-4d1eae449demr26329905f8f.30.1796715902533;
        Mon, 07 Dec 2026 23:45:02 -0800 (PST)
Received: from ?IPV6:2001:a61:2b1a:7901:c8c3:4c9:2070:2c6e? ([2001:a61:2b1a:7901:c8c3:4c9:2070:2c6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm37584376f8f.9.2026.12.07.23.45.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:45:02 -0800 (PST)
Message-ID: <fe59cd22-f416-4b27-80b2-6076af7114a9@suse.com>
Date: Tue, 8 Dec 2026 08:45:01 +0100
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
Subject: Re: [PATCH] scsi: aic79xx: Free critical_sections in ahd_free()
To: Alex Guo <alexguo1023@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179665825342.1185873.10052911793548071294@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.com>
In-Reply-To: <179665825342.1185873.10052911793548071294@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/7/26 4:44 PM, Alex Guo wrote:
> ahd_loadseq() duplicates the critical section table into
> ahd->critical_sections with kmemdup() whenever the sequencer program has
> critical sections. ahd_free(), the teardown routine, frees the name, the
> SEEPROM config, the saved stack and the softc itself, but never
> ahd->critical_sections. The only pointer to the buffer is lost with the
> softc.
> 
> The buffer is therefore leaked on every controller removal or module
> unload, and on a failed attach that reaches ahd_free() after the
> sequencer was loaded.
> 
> Free ahd->critical_sections in ahd_free() next to the other per-softc
> buffers, as done for a similar missing kfree() in commit f305a7b6ca21
> ("scsi: mpi3mr: Fix throttle_groups memory leak").
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
>      
> Similar fixes:
> - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing kfree of a driver array in the free path)
> - d1ec20a55f6c scsi: aic7xxx: Remove unnecessary NULL checks before kfree (shows the plain kfree() style used in ahd_free/ahc_free)
> 
>   drivers/scsi/aic7xxx/aic79xx_core.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/scsi/aic7xxx/aic79xx_core.c b/drivers/scsi/aic7xxx/aic79xx_core.c
> index 4abc7948187f..b0265ced36a3 100644
> --- a/drivers/scsi/aic7xxx/aic79xx_core.c
> +++ b/drivers/scsi/aic7xxx/aic79xx_core.c
> @@ -6166,6 +6166,7 @@ ahd_free(struct ahd_softc *ahd)
>   #endif
>   	kfree(ahd->name);
>   	kfree(ahd->seep_config);
> +	kfree(ahd->critical_sections);
>   	kfree(ahd->saved_stack);
>   	kfree(ahd);
>   	return;

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.com                               +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
