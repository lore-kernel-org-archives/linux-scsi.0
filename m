Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798214600;
	b=lWxsByfboCcPPgmcliitfPs/7NLwT74T56YA3U4bFYMZNqaJBCXrAGepNrz9FMY8mTMk
	 152w/GX2gV1OX3k0BDhGuQ6BPFMz13yhhwNC0MV0u8fPijzS8w1w+qQ4lECzrgb7TQMXd
	 c2DT4WLOehxMOmTOzzIHmvhjUimfdCQ20IUho6uNOVCjO/CYLddTQSlUo6VKUnwXTvvJa
	 8bX1A7BXmsK1z8WS69MnMnfQ98edwNynELxI5YxiQEiJRdeF775THA1G3g+YkGrYXLi0y
	 PAjfKZKZy68TJkLZcoJRV40ZWUlFtdvS0Jt10AXrnYyX9E5exrw8goPMpDbfGPTzjGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:From:Subject:To:Cc:References:Content-Language:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Tl6d8uWylqOX6Y6T34Gs4bKgP7u9C7dOjLDnx3Alu7c=;
	b=UTlzR4OEy5vjuLDdY+C02deDnoR2UyR32G8AoFW3yzFtTlxO/lvGYU7zgKphocLqUkav
	 OmFxuyfy+tj0ixUafh9llXxaAgqkN0T0RrntlQcTu5z0+tsEbX2ysNbYAkL/0VflQS2dB
	 cTYT7KnddLQ8CwhJt5gUBP82psMqkbvyszEVchpFIhXmJGVXEI/HVhVw9/ZONFcNTPxOh
	 gGewZ65wnvMWzEy1SUoBCbYP4GxadNIXWXOrJgUnuCJuGuZPgCPdFsFtZQC8RDQE2PO2i
	 eArnaW5d/RyVCyx8R4LboBcZFmKZKQMKCoRhJscu2OgzRJXzTc32oPcgHKzK5v8NYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arp2wuYW;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA2E606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 16:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arp2wuYW
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd03bf9e9so2180315e9.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 08:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798214598; x=1798819398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tl6d8uWylqOX6Y6T34Gs4bKgP7u9C7dOjLDnx3Alu7c=;
        b=arp2wuYWWup+0WNEG0+xMfrNGAmJd+6lRO3c6Qmxn4ahj5qBnfNsZscpZuGOXdfifv
         nFogoOWl2VwJp6/uEV9EXzzfRPuGtU2/QaAYHErUkTKbirBKqNri2iZSzOS3KLGI3Xer
         z/jhjPAAyE9f4t9a7q5gB5fJJpOSN087yLpUq+YLaYhuHRp/MqZbb1FIHe5xtlB9hG1v
         qvl9T4T0COiihhAbugZAj3f2fLQBfdsrYiI38fLmSzNdTcvYDFFcWHRBYlp9fASRG7w0
         hfGOMWJ2aQtA3VSvdaV3NhFhuVItU3Xz8nBBounOkgPeabd8RKQ+zy9qIQfBpmLPno4B
         Y31Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798214598; x=1798819398;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tl6d8uWylqOX6Y6T34Gs4bKgP7u9C7dOjLDnx3Alu7c=;
        b=d8I4M2y6oqFZ0j3/1ARjWj1BSJdk3yZ4LUUQnFgASRzSpbQjpDWbTc2KTcpJT+p2l1
         2lhFsAsmKBduxXkGHAHoH/Y1NnFOfi3XabKGjhC0KtQja3Y64z79bsBRDhzEDisTaJPg
         99nAUcen6uXjF6rjL38TCfAYQwgAverK6IS4d/eQ/yXdN0bmgs1sCvKq6hPFX+eNGpBi
         LXwxOVNcVJCRXUxFqSMuyJWmbAXfNbmcGKlTHwdiEdLvrT6RE8JSFyxIXavzMuXtUsFN
         6hJYofoWWMQVndQwE00ANjjwCBZsf5+X61TAKzCp5k857K2xuJ9iRovFDWL+w+n8HhKX
         UFdg==
X-Gm-Message-State: AB4q+uEz6uxGA7s82FjHpTMpRLCsv1SRUUAbJj91QyCt9XeaHOMEDiqo
	s2q7fQQMUY1fDfpAaKdlZgtLtlKfToAiMl/a7bn18IuzcqJqlIson+RnBcag3M8=
X-Gm-Gg: AZFdTZe4psRWFWlCHfWpgCTdXW/kAvtj4iwN1MqPATVEGbegkKywVgCqQBYjZzNjyZ6
	EYSIFD3oQ2viRZkn5apszXmWRQttdnJGrUpaKuk+sXXCFxYsr4BOgLJT89jeDMuHyDZ19JrhGu0
	LwmvhunHweAgxCBAIa0b8ezaYFj0WS4FQondzPsThcUuZKBtKIVav0v29F7gvMLozQg4AwJb145
	Ag/EdUkqBoYaOOt2hZOsCpOzJkRB4Vyrq/c3IRltTyJsoJeGH33ZP/qFnz4Y9T66fWkUBP4WmA/
	Q19E5nhWRYIIFugeiwEKPQWANNzjR+YjRG8YcJ+V824csb7BP4M67mAA8Z08zUK3dq4mofQopDK
	u2bVZpwARnBV2ItQT63xbu/JaOWNgwxmW7rXznrrDltrwPgSdtNmG84iP4mP6SRM/tyGWJozbHV
	cwBUmKHNoj2TDVKrNicXe4cpJfx18c8XPOzU7GJBFb/SIrINGa3c9/zSynNlCtKihTLEKq1WbNG
	aX0b7iyhX12z9EI2nHSt8h8WRHEEMNA/1pA332FAX3srWUKoXLYPZCCm4IPRIyOSXmoT2Z2go0x
	0qLkiZtR+X37RBNgsqs2qv+r2ll4VRVgdR+Kyn4oQvJLKEntamjiqVIxhfJMKH3wPjweC+Z85eB
	8bZLn5QZO5WhVi4g=
X-Received: by 2002:a05:600c:a5a4:b0:4bd:bc2e:8baf with SMTP id 5b1f17b1804b1-4bdcf8a4196mr120242355e9.2.1798214597881;
        Fri, 25 Dec 2026 08:03:17 -0800 (PST)
Received: from localhost (28.red-83-37-247.dynamicip.rima-tde.net. [83.37.247.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm515301075e9.6.2026.12.25.08.03.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 08:03:17 -0800 (PST)
Message-ID: <d0de8deb-5ed7-4c12-8242-fc8729287e97@gmail.com>
Date: Fri, 25 Dec 2026 17:03:16 +0100
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
Subject: Re: Dell PowerVault ME4: WRITE SAME(16) with UNMAP on a partial
 unmap, granule completes GOOD but leaves stale data (LBPRZ=1)
To: =?UTF-8?Q?Matthias_K=C3=BChne_=7C_Ellerhold_Aktiengesellschaft?=
 <matthias.kuehne@ellerhold.de>
Cc: SCSI ML <linux-scsi@vger.kernel.org>
References: <1bdf5aff-a267-4ae0-9c71-40691636960d@ellerhold.de>
Content-Language: en-US, en-GB, es-ES
In-Reply-To: <1bdf5aff-a267-4ae0-9c71-40691636960d@ellerhold.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/18/26 11:47 AM, Matthias Kühne | Ellerhold Aktiengesellschaft wrote:

> a Dell PowerVault ME4024 (firmware GT280R014-01, the latest ME4 release)
> silently ignores WRITE SAME(16) with the UNMAP bit set when the range
> does not cover a whole unmap granule: the command completes with GOOD
> status, but the blocks are neither deallocated nor written, and reading
> them back returns the old data. Because the device reports LBPRZ=1, sd
> uses exactly this command for REQ_OP_WRITE_ZEROES (SD_ZERO_WS16_UNMAP),
> so BLKZEROOUT and fallocate(PUNCH_HOLE) on such a LUN can leave stale
> data behind.
> 
> Device (thin-provisioned "virtual" pool, SAS, multipath/ALUA):
> 
>     Vendor identification: DellEMC
>     Product identification: ME4
>     Product revision level: G280
> 
>     Block limits VPD page:
>       Write same non-zero (WSNZ): 0
>       Maximum transfer length: 0xffff
>       Optimal transfer length: 0x800
>       Maximum unmap LBA count: 0x200000
>       Maximum unmap block descriptor count: 0x1
>       Optimal unmap granularity: 0x10000
>       Unmap granularity alignment valid: true
>       Unmap granularity alignment: 0x0
>       Maximum write same length: 0x10000
> 
>     Logical block provisioning VPD page:
>       LBPU=1 LBPWS=1 LBPWS10=0 LBPRZ=0x1 ANC_SUP=0 DP=1
>       Provisioning type: thin provisioned
> 
>     READ CAPACITY(16): lbpme=1, lbprz=1, logical block 512 bytes,
>       physical block 4096 bytes
> 
> So the unmap granule is 65536 blocks (32 MiB).
> 
> Reproducer via SG_IO on the active path, bypassing the block layer. The
> test range is a 128 MiB linear LV starting at LBA S=65536 (granule
> aligned), filled with random data first. "nonzero" is the number of
> non-zero bytes read back with O_DIRECT through the LV:
> 
>     # 2048 blocks (1 MiB) inside a granule
>     sg_write_same --16 --unmap --lba=$((S+10240)) --num=2048 /dev/sdX
>     -> exit 0 (GOOD); nonzero before 1044418, after 1044418
> 
>     # one whole, aligned granule (65536 blocks, 32 MiB)
>     sg_write_same --16 --unmap --lba=$((S+65536)) --num=65536 /dev/sdX
>     -> exit 0 (GOOD); nonzero before 33423137, after 0
> 
> Plain UNMAP on a partial granule is fine (nothing is deallocated, which
> SBC allows). The problem is WRITE SAME with the UNMAP bit: SBC requires
> the device to write the data-out buffer to every block it does not
> deallocate, and the ME4 writes nothing.
> 
> Impact we saw with QEMU on shared LVM (discard=on): guests reading stale
> data after zeroing (ext4 "bad block bitmap checksum"), and foreign data
> in disk images after an offline copy (qemu-img zeroes the target).
> Other users reported the same symptoms with ME4/ME5 and HPE MSA:
>     https://bugzilla.proxmox.com/show_bug.cgi?id=7983
>     https://bugzilla.proxmox.com/show_bug.cgi?id=5754

This makes perfect sense given the shared lineage of these storage systems.
Dell PowerVault ME arrays, much like HPE MSA and Quantum QNX (as well as
older lines such as the Lenovo DSx200 and DDN EF, among others), are based
on Dot Hill (now Seagate) hardware platforms. It's therefore not surprising
that the same firmware quirks and edge case bugs show up across those vendors.

> We could only verify the ME4 ourselves.
> 
> A firmware fix is not to be expected, so for now we work around it from
> userspace on the block "add" uevent:
> 
>     echo writesame_16_unmap > /sys/class/scsi_disk/H:C:T:L/zeroing_mode
>     echo 0 > /sys/class/scsi_disk/H:C:T:L/max_write_same_blocks
>     echo writesame > /sys/class/scsi_disk/H:C:T:L/zeroing_mode
> 
> Setting zeroing_mode alone does not survive revalidation (path change,
> ALUA transition, rescan), since sd_config_write_same() recomputes it;
> max_write_same_blocks=0 sets no_write_same, which sticks. The order
> matters: writing 0 while zeroing_mode is "writesame" returns EINVAL.
> dm-multipath only picks up the new limit on table load, so this also has
> to run in the initramfs. It works, but it is fragile and turns off
> WRITE SAME entirely.
> 
> Would a quirk for this be acceptable, and if so in which form? For
> example a BLIST flag that keeps sd from using the UNMAP bit for zeroing
> (i.e. ignore LBPRZ when choosing zeroing_mode), matched on vendor
> "DellEMC", model "ME4". We are happy to test patches on the hardware.
> 
> This was found on a distribution kernel (7.0.x), but the reproducer
> bypasses the kernel, and sd.c in mainline makes the same choice.

Before adding a quirk or BLIST flag in sd, the right first step is still
to push Seagate (and the OEM) for a firmware fix. As well as to make sure
both controller and drive firmware are on the latest supported releases.
