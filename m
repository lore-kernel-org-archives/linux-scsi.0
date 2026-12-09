Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844721;
	b=0vOLdBvTuENMrcFJxkU3th3u1W497D47QktS/yYj60FrMBv/aC/BWpjADBof2Vs/Bh8S
	 Pt/OeRB5LOme8iaMm604O1OZ6xztvqs3XbTT2O1uwLQk3jJy7v8kZxNT97IABiXUscMFm
	 srHE2TgSiD1uJ6/VTck/3Pwi3up6fwUlrr8FHN4NI48uUrfBZh0nrH2xlMmFfYpdqi11/
	 MCS5PgsMTMZetbJi9RFCgFNB52vLM0gbDfqTI8r/LGX/wMwcKwDEEKGs1pN3O15D4+NJP
	 tf3lWRTdaKhsOAMZHoOqyeeK+W4KvvLfxxbi3wONh/Rt0U7ytcYuGrO1cJ2/RPRvjbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844721;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=UlfWD5qY1/UA5MEENQvoPifrqNjNBdDi7wBz0H2cRRA=;
	b=3HG95WMsqkv5GHgX78ClEDmZCSoJjUxpdtyJZA0U7lQHjrm0wInKgB4uM9MgUxTmDfGZ
	 2NW/YIDCb17Gx2QJanI1aknU0O9t+4YCEjADNgV/m6v+MnMEVdO5HP3h+Ka6v7mChK2j/
	 FgcE6LNVwDqs4KgXwKiF1sOSBqhn5IIu2Z7LFiuQPtUzPHVFqfN7Z0NWO+GREU4SwdLHn
	 NQjB7At7mTHdssG009HycYuHmfskOMc7ZWZoR3+JzGwOmkotmc6Gad7HyJEdg8Ft7jdFB
	 6cMZYlPIvdmX2TP1W6sl0ia9iM7AvOw06r6qx1hlDNpiTmUq/Oz1PzLCrpatKT4JNeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GDoumcuV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EQj7J9W2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA0F606A31A
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 19:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GDoumcuV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EQj7J9W2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844720;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UlfWD5qY1/UA5MEENQvoPifrqNjNBdDi7wBz0H2cRRA=;
	b=GDoumcuVJ3w/mQhFW/v76rGHkSa+ze9qcrYATQk54RHkyy9sMePr8ipZUmwfoCn1O+IEwP
	s+Sp4J/9XmTo6fIpcF6gY4C8rZKG2goP5Z1HAr8PfPnA/RDFpix4cAJAebBl/yWz96tEqV
	TtXRDiLLfHEnHqkUiiFLsxL3CBb6V9s=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-42-DeenGhVGPXup8TbthgH_EQ-1; Wed, 9 Dec 2026 19:31:57 +0000
X-MC-Unique: DeenGhVGPXup8TbthgH_EQ-1
X-Mimecast-MFC-AGG-ID: DeenGhVGPXup8TbthgH_EQ_1796844717
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so321260585a.1
        for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 11:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796844717; x=1797449517; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UlfWD5qY1/UA5MEENQvoPifrqNjNBdDi7wBz0H2cRRA=;
        b=EQj7J9W2D58zdJLOszpF9iRfwnNuC+4JK5RUh6X8dNaEfjwMWIYJMpoBZ4zvo0FjbP
         wnLNvWrSIaTKRsy9pVUKFKJ358mau3oFhmiuoVwNMB0K2s/vEUGTCUiMUNtgYCEB0dFy
         kDGaAAQq+mfKKVghAt86AnRSi3tT+g+LhRYpOTv+dR84iRSyQvVtdRl2fyXbg/QjHfl2
         6uFwCjY3pSBfRcjyQlQdkwso2jmyLxUtOH2C8OamFt5XG9m2lr1ZZ7lDNxn0swOwHiMl
         EzcEBR2lkTsypJlwcawpFGL0J7NL6DJIWvP+Zea5DOCtalqdRhw0LZkPdo/9b+nYurvV
         XfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844717; x=1797449517;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlfWD5qY1/UA5MEENQvoPifrqNjNBdDi7wBz0H2cRRA=;
        b=RWOwDHE/tCgMEhgTeu1U1zrpaZfM46Ub0SLI6Y+A9w9TsNAKA8/1X6ufnDDtsvBlij
         5RaBHhAUa17iA6FDIo8VBrMZhtTxzcjxzcdBY558z2K7iE/9MD/UdsUF+DLH/0lhQ3hu
         Y1EO2gjbsDVhKyZP9HVtmm8C5fAbzEoRokCkjb5IW0Wfsa0/zAqL/nuHkzw6YtEbhz/A
         iJteiiThQLtC+XhR3Ck4aQaSmGDXRbsov5xUAdcKS9KBhxKQZ8kBC5dA8rpzkg3wLSh7
         NyazLn8qo3LV2k0rz4KjZH+1v0lpJucYYJBWVhgSvIePLviYKUcfi/XS6w6B5AWeqArr
         YWhQ==
X-Forwarded-Encrypted: i=1; AL+hErEc8bREDt/EFPLq+K+2ycX0C3mjD/sGKF+altoZIvV9GzevjZcK4GYksEmf9EFAKxW66itARAuD1W16@vger.kernel.org
X-Gm-Message-State: APuU4Z+7QcNlbGwWAnuIKYndK1Thb7+newf2gjiG38f35x/HAcMRyUwz
	a5Myu+sbmR+mjWmKZirP69YAqUKYQPmullEMti7H7WUeRL8FG4Y4Dkpl28EZ0+xHBEcuQwXMbsS
	/XzvjBVe67lkH2Qz2u04tzaRKL/b/lnnYgTtwJ2lv2BHkeOJpE/8+s5/kpPaaZTOqLsz6GXM=
X-Gm-Gg: AZFdTZcw+B/W2Y4PJ5N1oC5dSQ/Ey8GiIMiw03/tm9K2KR3iMjqXNjKS7uykI0dAG5b
	+FvG/zgdwi50tCGPBrwO2+Tf6uMwimuSBGG+StHno4erRnF/MVkQp/Yc7/RQO/HZ471ewvbIv5W
	xQPbyWNsfUKw8evwDHKmyt/AN1x62lWdl0m11OCJRo9lVmfF47qLgIbRvzJ1gw3+SSKHdgJZUSd
	FZIn5CnoUxx8fVa0THtX9DPHCBrXdxTg0nVvSiAarFlBY1HL3qEVnXm+yVUeJhkZO/HVIOQ21CM
	41+JX63mbe8zkYjoFVqFi4MBkuqPgH6Bt0vBxAW1ShTkcM+caRUi6B/1mWzNXC6W42vQgXKxpHi
	S9tTRxemH/YpUIgkCiOghccaabvV9PTsCiOppEa7x/dx6RKM9xkdAV8u1lkDg6McH124WpQCTzu
	CIBDSOVeirq+TQj2RdylQLrsEJNl1HYUvfYbthL3Ljg0zKcUUDJ3bVnbb5OEstAfiFPxjqB38=
X-Received: by 2002:a05:620a:1b94:b0:94a:b576:ee1e with SMTP id af79cd13be357-94ac2e80dc8mr691904585a.67.1796844716905;
        Wed, 09 Dec 2026 11:31:56 -0800 (PST)
X-Received: by 2002:a05:620a:1b94:b0:94a:b576:ee1e with SMTP id af79cd13be357-94ac2e80dc8mr691896585a.67.1796844716219;
        Wed, 09 Dec 2026 11:31:56 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac441f01bsm252102085a.16.2026.12.09.11.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:31:55 -0800 (PST)
Message-ID: <8320d1b66f20fbeefda908fe0367e2c168925e4a.camel@redhat.com>
Subject: Re: [PATCH] scsi: core: Fix cdl_enable sysfs write reporting
 success on failure
From: Laurence Oberman <loberman@redhat.com>
To: Nick Spooner <nicholas.spooner@seagate.com>, "Martin K . Petersen"
	 <mkp@kernel.org>, "James E . J . Bottomley"
	 <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
 Hannes Reinecke
	 <hare@suse.de>, linux-ide@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 09 Dec 2026 14:31:54 -0500
In-Reply-To: <20261209181739.10532-1-nicholas.spooner@seagate.com>
References: <20261209181739.10532-1-nicholas.spooner@seagate.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-09 at 11:17 -0700, Nick Spooner wrote:
> When the MODE SELECT command issued by scsi_cdl_enable() fails with a
> SCSI
> error, scsi_mode_select() still returns a positive SCSI result value
> and
> scsi_cdl_enable() passes it back to the caller unchanged. The
> positive SCSI
> result ends up being reported to user space as the number of bytes
> written
> since sdev_store_cdl_enable() returns any non-zero value it gets from
> scsi_cdl_enable(). Therefore, the write appears to succeed even
> though the
> CDL state of the device was not changed.
>=20
> For example, attempting to enable CDL on an ATA drive while NCQ
> priority is
> enabled gives a zero shell exit status and no error message:
>=20
> =C2=A0 # echo 1 > /sys/block/sda/device/ncq_prio_enable
> =C2=A0 # echo 1 > /sys/block/sda/device/cdl_enable
> =C2=A0 # echo $?
> =C2=A0 0
> =C2=A0 # cat /sys/block/sda/device/cdl_enable
> =C2=A0 0
>=20
> The failure is only visible in dmesg:
>=20
> =C2=A0 ata2.00: NCQ priority must be disabled to enable CDL
> =C2=A0 sd 1:0:0:0: [1:0:0:0] Sense Key : Illegal Request [current]
> =C2=A0 sd 1:0:0:0: [1:0:0:0] Add. Sense: Invalid field in parameter list
>=20
> Fix this by converting a positive return value of scsi_mode_select()
> into
> -EINVAL in scsi_cdl_enable(). Negative error codes are still returned
> unchanged. The only other caller, scsi_cdl_check(), ignores the
> return
> value and is not affected. With this change, the example now fails
> with
> "write error: Invalid argument" and a non-zero exit status.
>=20
> Fixes: 1b22cfb14142 ("scsi: core: Allow enabling and disabling
> command duration limits")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nick Spooner <nicholas.spooner@seagate.com>
> ---
> =C2=A0drivers/scsi/scsi.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/scsi/scsi.c b/drivers/scsi/scsi.c
> index 05232ab6366f..69a182c8bf42 100644
> --- a/drivers/scsi/scsi.c
> +++ b/drivers/scsi/scsi.c
> @@ -780,7 +780,7 @@ int scsi_cdl_enable(struct scsi_device *sdev,
> bool enable)
> =C2=A0			if (ret > 0 && scsi_sense_valid(&sshdr))
> =C2=A0				scsi_print_sense_hdr(sdev,
> =C2=A0					dev_name(&sdev-
> >sdev_gendev), &sshdr);
> -			return ret;
> +			return ret > 0 ? -EINVAL : ret;
> =C2=A0		}
> =C2=A0	}
> =C2=A0
>=20
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364


Looks good. scsi_cdl_enable() should only return 0 or -errno, and the
positive SCSI result was leaking out of the sysfs store as a byte
count. -EINVAL is consistent with the existing MODE SENSE failure path
in the same function.

Reviewed-by: Laurence Oberman <loberman@redhat.com>
