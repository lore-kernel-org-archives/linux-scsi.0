Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=DVWBy6W2b5OseC0JqTJpHcQYlJsLPo1bfxPjwpWPFIF/zONFFjc2+tKT1bH1+KVq81jX
	 aubtaXACTr8MxVmu3a8FynOLCYVisHlk3nsFzJ2SpFTQZwqJKKqMnmYgGZBYlhftODAsi
	 VDSvXjKIqaFH85rCfAt/Ve4RbvTfhU07/DrCyde5sEztiMq+0UnOx0ET26dhG9FVvmrQu
	 WzpdTlhJWjuJrXgDCq00/DpLG157QG9ceWUmWac91Tq2LKJuat1Pmwki5z4un/CRKbDrD
	 +2wL1XkZZR84ROvLUBU9ShKfDID4cEQza//Y3uP1A4OEg/Zsveqy0PORDNHiwlYWMqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=hyPCMnHcjFhdptugGtaXpZMhOoKXGheVGz6n2iBfakcc7kjGkYWSsnBGPDtwUKTFIN/7
	 yPRmHV4ClM0MyFPNWv7OrYKoBzXn1AXePCqn6uVRGdZ9YHMQLorjABiFi/M6e4459T6CQ
	 OkfHSaCF2NANbuXaixt5LvLszA9OC1OLKRDUst+3mO+Ad7VReJSIbleQnnIi+CWb3EHFf
	 S66GHkfizJLhZsuZBinSziqppo6UP/lAhaok+/hxOPoEQYUaCMyfKx2Q9eYZ6gdtWaAAV
	 JYNMCZlXt1S2pwmqJCC4CNkcykN1ot86c1JIiOcdOU5SpONllUy41I3cEwxWEb1f2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDB5606A32D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so271463f8f.3
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=akrsb+gr06cji4HlwaufoKzCDlixBFfku6Fxlwn/cEc3IUIR8IgO+zZZo+JsozhLEQ
         aSi+QWgXCIjhhVMebLdhmXqDf0ObmfhmCAU85uJ7sTY8bXNPH7/z6QvwuijDTyrN9dpS
         WU72YjLx2DgV4yL9ugF5rq9x0zePbm7/LAH+yISMcXR5lJPHIMWZqPaMRvr8e0pdWv9D
         0ryHYvlbZ8F5Lv9wA+IsuO+xYgJRJkf0kW4vyZKrg76G8uLaLibf6paccDu6hM0JvQVU
         rUJF3S58FaAx4Sc6nu5W/bP2sFID8AD7/2iGPkyccrcfgCX+4dleIlGQixz+9+B1b/3z
         bJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=SOLycAnzY47UdSWpdwCAb7UIevsl7ixz/hpd/2yYlzP7tgNGhlXMv2ScJFMIsrrozc
         zAw6Y2gE3/eykK2V1twfTm5iJcvEMfrydEYo5Dl9R+34HrDb+j9K9TCo5lnGaX9ZMATz
         MloDAtV8mHsBHCL25pqsNFkONXnQVoLF0orVbGOS7zQs2XRMT2w1H1OiOlwbltKk7uFB
         97pu2a8s2yQUQ9BylJgGHlw2fqIT9FljY8b7Bi33/+IJj9xFhCcKfOMtV+b0cbXmuFlv
         5iXhmIsZb/eGVe6HxG4HDqyMBY0u46LROpUaDcreMZgeE08GRldk2SfTQuNKuSXVfoY6
         M6uw==
X-Forwarded-Encrypted: i=1; AL+hErEJeurRYTN7efd+hZIIDiElDHuNrs0qiLt6lapEoSEg1Vp5CfmIFULcJ1TG+fTkGeg3emJ5AJX4egA9@vger.kernel.org
X-Gm-Message-State: AB4q+uECqImJlVbgS7pEt+ItkIItrhzteqhtxztRmCCI6MwzibCvL4X7
	c3CV7C25OFXlB/VUYJm9udyyt7lT3NRpOHQ+h83XPH23UNBCVh3EHJ1Y
X-Gm-Gg: AZFdTZcBUa44PCzh6HNzteKc5G6lVG+BEEqiAfNvvQUceot4WFVIOgLOW6ml6MFCwU0
	uqmCR9lEKMp3XarpdnhfrMNT8qgFEZbV8bZDaLflL39RFNkm0a5i3fUQgIxW3WGQT+pJgMNJOTM
	MHC4ox3mPP/CKsOVT6l+uUjcSmTDUvBQm4tSxT47Zz4YUNgZBxcjMtkzf49rhWrIi5xZ1+FEn6C
	Y3FzO1BTMXv9Xgm/EGxYJo8mpuaiRmIv+kFpv8NCNN3sVEgoGCQ0ZOt6Soyc4ZehPkrr3gUnCMr
	jsgWwBP821bKltKAiZE73gTQoUXGbmtBTK0Xc2G1OOv5RTYkA19x0TPA87f8O5WNZNeZi89XeBb
	97i8HkjFiRulivmsZ/3YLW2kWZ3emoxGC+TLGGhnAFnUB9gKxlffXcc/68QqwpKx3Bm9raGncjN
	yMWmvXtdXkTm6UqMC1v0zT6qyrnxbnqR4lXR/yMVSBHU7K5itoY/tH0EbQuqoIS/TMTQM8Pteqc
	r6apIfxokPp/7nQ83+lQor6oOTvfFJtXdmpU/XYy2riarpBs9N2fB8zeDnh2uA98JLhkcG9NMLh
	g80K66cyA+EUZNGKXTDQgwvwWh2VFLWjLdud5FjdoLiEq9LACiYDjQVZMlYB7rZ3OCMhtQNkSxS
	Qi+aKCWjTr5KEIEWEPsXrIugfrbpmcadRzw4PkTZgkyMC2rdLdJndJvOkvusfaK12d+lKIF88TT
	fqfyybNqCoPhtR0Q==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

