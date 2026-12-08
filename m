Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699882;
	b=A8VFoc6pW21mwFwjcuGaIwvfn8C81ezQ+bMdtr15CWDRkN7nxLOVXhNuBVY5ZwCAvJlu
	 EHvGweM2Fc0J0VGPHhgUW76xOvb/MaAHa2eM+QT6hMpuG6syxHKY/UaO4AvDjsd6cE4cI
	 97BYb33GA/C2CThdqHMeI9fACZqpae2H9QggAdga7JHKR+/HbQ/52NnIoYpIXoGqGF4sv
	 vvvLt1drAGOFrIDjLjdyTZsxEvyXtaSFJrwkdxxNgqcFKsejenXaL25iCcQVnrcaDCtZw
	 sy4LkxJ4vUI7UDAf+R6g+rYYa4wF0LAHBG4CyIJx6IHaWhzK9NoZ/05kAx8Ogzm4T0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=HQZPUiQ7MgNbVCdt8LXnmwdk7jvR4W5mSBmV4Jew3HU=;
	b=x024iOqVotY/KmSRriZpbP38Shh7eG5+vttyzcWjxqAukJtyHKWF3E5B0lpjKPhdFU1k
	 EDWchBz1HZMfXYNo1/iI+vuXYKAjPeyEeSNGwx6I7kPhv4ptZEiSBqeSxbMmclx75SHY+
	 mMEs5k5BTfR4kwlPJWVU+QRdoFQtrtSSvT9YjVz6LX4u9RU1H19E6AhZs6orCzalXrgGn
	 WNdZ5wE+TJvC7pWFmNGP6or5A1sSZzfeTDormiIriCHwJ8VkAi/fuzAiEvBr2swO4SLaf
	 dtWZVglzb9xxiG0sWdymQUJDf5bdRj5/sw7jPsvAj9e4aQIbkNkJEqUl2BPQg0BfctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sIGeodvJ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D3C606A335
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 03:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D3C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sIGeodvJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so28726955e9.2
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 19:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796699881; x=1797304681; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HQZPUiQ7MgNbVCdt8LXnmwdk7jvR4W5mSBmV4Jew3HU=;
        b=sIGeodvJvneKyE4qmnLoH2nqUQA6kcTrmpz23Xz6raIAgnEUjCbQoAOTFdePXvvYQ3
         Wu6cn+k3zjER4ema/94UFG5Mb29Q3M53Dan4dqNdsLFCvPrF+3x2JAyH1dQE2gGGJtAe
         GR+ow/FiejgzLsbe/14HTGa9zNmOofhKgGHlc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699881; x=1797304681;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQZPUiQ7MgNbVCdt8LXnmwdk7jvR4W5mSBmV4Jew3HU=;
        b=RB84VycJHk+WWa+7wuEN8qIoc3+QNVslduLEHM5bFciHonaTFQsS3IxvOZvAnaqMaI
         x7hZOnBFsdLoBeSY4rn9S+UMaunsC2RnAbWMKxEsNrzhL9TB0Fcu8dkWutMBTX60RO+Q
         HwuW67R0QFvYuE/vqBIIxkN1yhniVk8quoSQxnuoqWeOpNY7+2x8zySiGBZgLrEoIH72
         LmC1F9QeAbKXWWg6y2PvLSUa6AC/4o46oz1eXTyBclGGP/vslYW/QEMXOLWrhtc8a2aA
         yDA2z/CPKtglDdzo4j1e4ARTr5C2530yuVR7uAn1GewrS/qs/Zshk8os0m8LHtn/IxBv
         Cfvw==
X-Gm-Message-State: APuU4Z/AXeYbAJ1I7XnfFJzLhEAmfihsM/X2AKPBoc/HvOgx+ZU6VHU8
	38MJrXju29E3aiwW1EkkOBI+fAZ5bMwA7dvtGf4lHxh1oscJPMGRy6GU2P5AzZ6OZNciEwq6q5P
	hi+71TzpOeasnqnM=
X-Gm-Gg: AZFdTZfZqAVBJZ40whr+aehOkkfkhfaWD7ijeKkIce9K+r/qSfPhS0xU0WVy1FQiZti
	ci03uj72uHnACRrKKVbEMirSJD53uu5cpxOzQMBSch2PEsp0WmyCL9c1YuuH9m0k9dYwPECdlLI
	huVTnI//T5tiGOEl491ZJcslT8W/KPsyf2cn+2kKjl0PISFZ9ex51cG0+1LvTwbnflo6ThKcwwG
	L5inylUncdCIpVmTg0tNmncBLB+nTOXnZ6PgfCkoIIOIG+reyKg5AkGKVL7+oNn6lAxXOAD5txi
	a5MazCbZHxiyvRnNKk3WmKzeyhctuDUfCoJ+i1F5ArHToNF0NmN7/qtbJkaQWk6Qf79giauSWkT
	vejixBXLXopP4Ff//z/dzC879pCXbxUcI4K7zMXlaJUb3c4XmVYBHKbAs3+PtU+Y4D7MWdbnE7B
	Vdb2+993JOrxRb/eYBmwsbBN9A6RPd4DRTKjxczGDrcrbmvI1y2vffaenDVysmxd3Ebx4iPaq7i
	OyG29ssX22NwzOfHqiBtXhFPWKdAE2bE4OOCymWt1WTa/o1tgsCB1NBJIZ2Z+WNqOI6jSZsyFf8
	E3lOOShtcdUqJDZQTG1lwfJVi+QfZ5JRMN9BL1zGzN83nczL6JQiglRsO0o1ltzmD5J227gvhWR
	8W1L8wPEwyEvMVIKiFfyD1/5Zfki9C5WTg1rYnFjuREhMevn6LGE6w6NYuPQnhoja3j4+uhGuVG
	QO9Zp3mbWwwMibTpB32Tsln9HZUdhqHyhBoyd+eTZvokFo3bh5C7c7dLrACrD4
X-Received: by 2002:a05:600c:354f:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bbeb8dc31cmr261842265e9.15.1796699881090;
        Mon, 07 Dec 2026 19:18:01 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm38947315e9.9.2026.12.07.19.17.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:18:00 -0800 (PST)
Date: Mon, 07 Dec 2026 19:17:57 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH v4 3/4] scsi: sd: Fix WRITE SAME(10) count truncation and
	defer capacity growth
In-Reply-To: <sashiko-outbox-253135@kernel.org>
References: <cover.1796609223.git.chris@chrisdown.name>
	<edd3dae0547bdb67dceae680c9bcbca11ec95e6a.1796609223.git.chris@chrisdown.name>
	<sashiko-outbox-253135@kernel.org>
Message-ID: <axd25ddyDWXYVS_g@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Can zeroing_mode_store() commit a stale lim snapshot if
>sd_disable_write_same() runs before the queue finishes freezing?

Now that's a lot of reports about the same thing!

This is the race from the report on patch 1 again. Reading the limits again
in this store wouldn't help provisioning_mode_store() or the block layer's
own stores, which have the same problem without this series.
