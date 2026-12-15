Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306462;
	b=4kn3cQUo4dYXk69pdzzRyEeDpXkEgyo7ZsbJpmqs+hEmdz03LuQJkf2G1U0lKuA8wlyS
	 AUXDd6ye5Cf45YwZ22+rkhZJtIaqx+gSKW/MiWMVsqSw6vX4S1+/gy/9gOsCTqXx/O+Y5
	 73mtwWwgiC4D/kck2jlTiPvMIgHra4msPwJ3EahV2O92gFVgrZTBjjERauHVlmHmmbxFy
	 l/vZIE62F/U+7XTSz9/3YpLNg3tPARwRaGcllu1ItQTxDq74Vkp5nK+9kzx86eAV4MPwK
	 lYRBV/ODXCcAQbagFLYQpDgqljv87Faatu28QyYVWY4JzVBv+0wsXrN8aboMyDAMnTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yCI1hw3mnvP4YCz75+qb53h2nCa/XDSaZ4TajkB59CI=;
	b=bUOIwfPc7i+sDf4EIncp7jaidL/NOJmRdTS9rD0iOlcoUpJ90wLuBYsFBQQoWFMbamdD
	 wxpjRSMeu4edfsyhcRislgSPyqkTu1yOVqf/zWOo79r2MFTzau7bFIzfhulqJ3Zcwt8vj
	 QE8MXfWPKdCZiTCW8+Y5oB5NQi8amav0NchSYVcds/kpxGpTCl2SmKDmMtH10w+oQwKsv
	 TtoaymVtJxT6MGnYneAwR4FNw6JIn50TgPW5ctl/ywsGSvrg/T8jmYd7fGRg+0pqDF2CT
	 MMjarhl4MF0053iSBdy9jKLDVyVuz9eEUhq1waVsQERXqy5eS+8WxFXJ+sTJOc/Noxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=RFxIFLVk;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E442606A31D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 03:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E442606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=RFxIFLVk
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94961ed97bcso34794585a.1
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 19:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797306461; x=1797911261; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yCI1hw3mnvP4YCz75+qb53h2nCa/XDSaZ4TajkB59CI=;
        b=RFxIFLVksUE54qRx0z/5vOwBIkuqkMls1yDEX1SM3Qub2FAPgeUM22gpwP3L/3nD1W
         z1IkhNfiE8NZ+IUkisiFuSjmndLfcngufCsUf4r8IZlOOnRolkm84OZ+sWMLm0FoG5A3
         1tXhl+65rrwJH9V7qOs3KxUz9XsbeVLpnWf/CqllgMjkRRPZwTm5mmBF/SCmH6QjTQrl
         HMoXwwRZZhgMnROljdkdASQbG/CYFqvw5tJKpFJCuQ0hRkblfs3fUw2Gqb0ikJf1GlHc
         HxXXw/M+0PobOVAn8Ai8Hp+QORjYfg8482Aj3v5xuigOrv2+I5U3l4QgTCiHVstEGg7S
         yC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306461; x=1797911261;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yCI1hw3mnvP4YCz75+qb53h2nCa/XDSaZ4TajkB59CI=;
        b=jH2eYSuo9adjCuec1QVQDbzqM64tlwRude5iadjm2gXPic3C8LPKcC3ucnprC+Wmoj
         t1xCsZl35bxOurw5g5mdKXl2R5ynQn4bmmyKqy3cGu3c5jZt6LQCobpv7wRgORQZZe8R
         wA3sct1GHUeI/Dx5/GqKacvwi/FpWepbbB2N3vR58d59lpvftUBS5JNKYJF9OdhoxS8L
         AbGoH7DP0FL7Ck4dF0aJPhj+TTfWWgWqAI8qvP2o2gpe+8+YzZ5OEt3jJ0lYGa7NEv9e
         EugeXGdcE3gFC8ZutP/MpuSG1lXynXxa8geItrJez9bId67Y7a2V+0fI69/ByzzLXLE3
         wALA==
X-Forwarded-Encrypted: i=1; AL+hErHwonKzjZXcQGbLcr3CxE6+dEtBWp5W5lmxXxmtq30g1M4ch4wawPRA8hoTUwtwDCSQcuoUhRPufX3g@vger.kernel.org
X-Gm-Message-State: APuU4Z+YNMuNG/GIrkFHELo9OtqgU5Zi+y042o+QdzF7KkRKNqsK40Ju
	USPWVgvd26WAcCUqCJrL4XUWyfPIcg53o3YBbBFeVmg1VhdQUrPkvSmR7H3C8hQraw==
X-Gm-Gg: AZFdTZdbHi51Dh/mnXqWfo++Q/DAdjATKTAlSnAsGkpHz+nCBL3nrck7PRQ6xm1e8V6
	jf/82n1KtgALANHFWpAirubGsZx5rWmMsuIq6A8iCgoMOBmsN+oJRWG+9S6aEkMfa6GQfXJC+nb
	b/dIcVEZQzCT41muhsEB2GRkEGIkE8L1ztSx6nrpBcxCiDzXYUNdsOApPQMd7vHb41bJgMNyRoc
	VQaobgXKF3FOK6M939MxriNtvVosPUkipsbM/l/ZqKNHTrGTREx1cZPUXVHqTmvsZyaXK+HLWYY
	bEMv/JdS6r8fWM9PzLGIE5KBzsNW+3ft+UIVPZMfPYx3P/qA7JLaTMgeZeM71XxgV3Lw2Xgijrg
	alJmcPe8xc2Mn3BxTOgQ2xCKBizg9vDRJVTggQ/dsZ2Fy4dUmSvQofR62gYDLqI/dzh8Nq8w70n
	IN9T4iYXHCf8JoPkqiKVKVwhB9wI9qnOF/Mj1FzDD8HFWW1pHdCaFuYhpPwykovqU+34cGNVO3J
	BWdQcQDesI7/Bz72QPNy4hSwpAoHQDyCK8MnHgY5dQUbPPyUI46eNm06XnIqcT2GphYrSMa41gN
	4Tc4XdjBP1Hgz+nnPs0EzqgR8qklGKUOfZhYftQjdaG2DFPmPNk=
X-Received: by 2002:a05:620a:4411:b0:94c:b08a:2a01 with SMTP id af79cd13be357-94cb08a2f1cmr108120885a.20.1797306460976;
        Mon, 14 Dec 2026 19:47:40 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f1ce19sm20973585a.31.2026.12.14.19.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:47:40 -0800 (PST)
Date: Mon, 14 Dec 2026 22:47:37 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Oliver Neukum <oneukum@suse.com>
Cc: Andrew Hunter <andrew@hunter.camera>, michal.pecio@gmail.com,
	linux-usb@vger.kernel.org, linux-scsi@vger.kernel.org
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
Message-ID: <b71e47ca-5ebd-474a-af76-2b379081b5b5@rowland.harvard.edu>
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
 <0dc5d9a0-8b15-4d5f-8f01-78a71a281fb9@suse.com>
 <CDDAC087-0221-4273-8933-F244829BF8B7@hunter.camera>
 <3e2980ac-9920-41df-8868-94fe0b30e99c@suse.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3e2980ac-9920-41df-8868-94fe0b30e99c@suse.com>

On Mon, Dec 14, 2026 at 09:02:11PM +0100, Oliver Neukum wrote:
> diff --git a/include/linux/usb_usual.h b/include/linux/usb_usual.h
> index 712363c7a2e8..3821b17bd9e4 100644
> --- a/include/linux/usb_usual.h
> +++ b/include/linux/usb_usual.h
> @@ -88,6 +88,8 @@
>  		/* Cannot handle WRITE_SAME */			\
>  	US_FLAG(SENSE_AFTER_SYNC, 0x80000000)			\
>  		/* Do REQUEST_SENSE after SYNCHRONIZE_CACHE */	\
> +	US_FLAG(QDEPTH_3, 0x100000000ULL)			\
> +		/* Limit qdepth to at most 3 */			\

Are you aware that this won't work on 32-bit systems?  The driver_info 
field of struct usb_device_id is declared as kernel_ulong_t, which is 
unsigned long, not unsigned long long.

Alan Stern
