Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603463;
	b=PlJWvZ8KMLuzUdhGLwU5liu0KWYF2qOSqB6XxVRjdaTXTwCX8qOY84tjiVIEPfFl/Wdn
	 ApiYRn6r2wgb1znKEivKKRoAHTP+gmX1HokPmSpAhSjsnaMbaE5OUSKCBqmLYZcKCCkDi
	 dmyWJ2wzZgsfwRGKEqQvXmQwySPYC9WNwZpjVE0LXU8BKNp1iOnz1YMXnqQM9Hxl0Pab4
	 d3HsBVD6/nlNbvdTQ2ZMGOZtT3jJIMaVzwaK3R+JMZ4gvRxQIO2QiG968anpHHtTQbCNM
	 RP+ksn9x98cS5WsyxEJrhKJdiH0An1pv2fjetOjCDYPhpBA8vypcQnIs79Fqw2PElDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=T0o4jrM5tdin4bQsXNNs265WZjj490O+apN/8VYX3ho=;
	b=GMr1nsDsF6oaEsHhQPVB6VLbvdBjHmj0Q1f8DdwNdUKxEaowEYenuXBE3cYeNyb047b3
	 gAjfzqB1VJinPk90WmcxrqITvth5s7mA0Hhb3CUUOMDkE1WTAcNJ806Q0uff5E1/g9/ff
	 tLH6xXLJE9t5PD/HO2KwdCvSN6U926X11tQZZGFLaUtztfq2HjqPXezBASJv71jqVrqho
	 UV7FvYQlOCW+uRVs/eLyDDuzgMHAblszktHw3gyyG81/CoAF+qrUOuFc558DswBQzDTlp
	 h+d7hO0f2dIwv/CRNPWs+KLdT9KwA7viADfeU8LTX1ppmmK1t++tz7XOylmFE/K9eIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iv4vwNyF;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1C5606A321
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 00:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1C5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iv4vwNyF
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ae5389c00so1711012eaf.2
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 16:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796603461; x=1797208261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T0o4jrM5tdin4bQsXNNs265WZjj490O+apN/8VYX3ho=;
        b=Iv4vwNyFhk4orWZlP4TxnGC1dBaODBxdArBI4ryZ51H9xjnhpeksfl9Z/2rVDgvmLh
         FG/4W39/jBZDBDF6+HKvx7Lf3rmr8lRvar+p2Zmp0RwiE9GAX3XAjTO6gBhJGs1jv9Pc
         yra2vGA07YIDrvyhi2x/JsG2tvYASIuk1Ny/YMEJ7aGllAr9se4I9cwn2QLgXlTa6Wsq
         KOVtCTRy74VHPL1KAT7/JHP8+IcxcgBCPB8Sdmw83E6328vJp0KfMHpsW8FSd6zD2A44
         wIlRCKRi1m7E2EQfgNfb+08CTedu0tcFbtCEeCQKOMw7fbXdF53blZeP7EAReR4uP+m5
         CGrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603461; x=1797208261;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0o4jrM5tdin4bQsXNNs265WZjj490O+apN/8VYX3ho=;
        b=r0xkJyF5W/JVb82frPg7Tg+TERSTUfotmYO5YQbOIT5rbpq/Y0VNb5ERCLCXF/A6My
         t8MdAuiNTH2ATyVKEueq+3Lsg1FZ9M90NRaTO80EIS2bqWVW5txQ5y0bznNgA0gVUzY1
         FUH5zv7Mf78NYCXQGbzWEfmolZ1a5YsDpiP/lvcBWo0Wc4Xt+gOXe9SgYg11x9o3JDWn
         1q4vJq1lrIRukq9zo7E1pcjo49nYQYnmR/9fh/V7dfBerrqI9j5e9Kyum6h1oAeLfUw8
         KQM2z8GqcExLrjX7fZ9SzV4r5EFegupVlGHnxQyjYN2iCObQKmOJ/CUaEWSH9Crby9Ud
         N0uQ==
X-Gm-Message-State: APuU4Z8DKt3ilOnuvY+O8YraR8k+pfVHdNgJtdmul3T814sxYBk3GMrB
	ICEIgbA9kkVls+p2lEquY7s4zV7aiFAZBNSENzf3sYN5FD4jPfOikD5o0LlF5A==
X-Gm-Gg: AZFdTZdNGDPXlaCzV6TgP3qku6LWrQVVf8ZtMZaoKckwq3EOXjB9c/pN87CM+Z9LH2V
	RjolAZXAmG+dyHHDVDB7+cXcFTuAZXZJPSAGiNJci30LSxSoRGMQSoeNOe+S0ldK1DN7UDu7Z/M
	oYM+9Bmqp2fCITvx0qJ0kWcm12L7aehAR+id3RLcGGxRDXfTi/ATuznTvgZLSkpO5T8dbGEXKMz
	R3eAdTQN0CJNCkEdXh2OR8LlZBAKtSRMYWyeKM+LzYH2Ist14Z1CQ4VtZEnVJqDfRLRU6D0O1MN
	eRnjstm7aQrD10HUA+iS1wv7yB+yYAngWNCjoMTP7V1Yq3SeQiPwZV0gPe/DvQ1sIczqbr4ooH8
	EI5csX97GMxQZZnvfNo+3CVK+n5eHl8sYc66tbg+ZhcGLx3fDzwbWLe4fRfjd6aEiC1ktvhO108
	N01GT+w/hJ/FM/A6bJ5LRJKWFHHsgiJvYprOS3s42hNMSHBMX1/dof2orXVFdBTK7HGHArXl9MY
	WXnj3vrrh4Xe2GYI5lZ9zCGI/Cd5f/TGK1N+LFF7sXmw9pxhbXL6ijPguxQwn6qaySxgwxS5ZEk
	DhLbKkn5DlZJL2ZJrO6r
X-Received: by 2002:a05:6820:1344:b0:716:b9a3:e7ae with SMTP id 006d021491bc7-71bf2071dd9mr7026241eaf.15.1796603461524;
        Sun, 06 Dec 2026 16:31:01 -0800 (PST)
Received: from ise-alpha ([2620:0:e00:550a:642:1aff:fee8:511b])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm9421546a34.13.2026.12.06.16.30.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:30:59 -0800 (PST)
From: Zijie Zhao <zzjas98@gmail.com>
To: Paul Ely <paul.ely@broadcom.com>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Subject: Re: [PATCH] scsi: lpfc: Zero the RAS firmware log buffer before copying it out
Date: Sun,  6 Dec 2026 18:30:21 -0600
Message-ID: <20261207003042.3943074-1-zzjas98@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAEQnVQ=9iDA4PHPeHpTiGRxqgc5zLg0T50boF-yinytQAq25Rw@mail.gmail.com>
References: <CAEQnVQ=9iDA4PHPeHpTiGRxqgc5zLg0T50boF-yinytQAq25Rw@mail.gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:45 AM Paul Ely <paul.ely@broadcom.com> wrote:=0D
> Broadcom has already made many changes to this routine based on other=0D
> code review tools.=0D
=0D
Thanks, Paul. One more issue in the same function, in case it helps=0D
with your changes: read_size from the request is never checked against=0D
the size of the firmware log entry, so=0D
=0D
	memcpy(fwlog_buff, src, ras_req->read_size);=0D
=0D
reads past the end of the 64 KiB DMA buffer whenever offset +=0D
read_size > LPFC_RAS_MAX_ENTRY_SIZE, and the extra bytes are copied=0D
back to user space. It dates from 191e2f749370 ("scsi: lpfc: Correct=0D
errors accessing fw log").=0D
=0D
Zijie=0D
