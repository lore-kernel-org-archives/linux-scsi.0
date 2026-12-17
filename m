Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501930;
	b=V+BtmpHbikK1lJ1uBEScqyczhQ0QvKO8O9nDsgnIfoCG782tRDKs5SEoeI0GaoxWb6ca
	 413Y4+BgniSw70Gl1R/1auTg+ecGI3mw63Z4DEp783bir7To9Xpiq2tBZyr+MW/aNH1ID
	 HR9giaQnl1ItcmvbjxndUdGrjwLime5/aYnWcRY6j0c2Bl9vnez2T9tXgsslnBwOZoz/D
	 g6Ffw6dBnaalUkWscwYODkt7CiRtld8opGA1PMnxU5ZcHQIh7FPfS5hYv/CK+WzXajnJ6
	 7ejg08aCgVTvL2xdLYE7e8yGkUBvhZGYbvPFwuHdq09MQxkFTc81vhErLGweKEmXBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=gIRKTytANexaLdlXIIqB6lZe15N2W3eCzebe3PDJh7pisu3zGBJlNdH0xIKBHkou3IO+
	 UiXHQ+Z0j86AxbyO2QXYq6rTn9vznpkv0cIxdhc7QzpeUz7n4+Nk9FIYilzjWvCaVEpxS
	 1D/lE16qz0lNwYzNLkJXP5E4p993jU6lTH2GWPO4gfjK64OBxBs/5lqjqs2dJVDUMKUfX
	 XdD73gJ9FvIKJODVPtxsyiXhL8Ke+LbCfkzkS7qweXleUEB68U1aladx63IAzTMsDlYfM
	 eG3ax7DXObmYd7bvtz2G7XzoE8u9pXrEjJqSkOtSn0xGHiuoTzaA3fAdHt+EdeoHt6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C81606A338
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C81606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so342850f8f.0
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=BkS5libgAu8xZ/9rClKZTYogwMYrcn305FrrbfbyehMy9gTedk7GK0quQxLt5pDOAl
         dInxIvdai4/pyoHvxBeyLuVcj3H+TmNodb+FMCNU2kZb6inrasJ+GqZio2Vw/84D7DfA
         mq8KV3AsOaaVnZsUI9L42fd5XbU5t0AEp38sMgAV1aof80FL339Wl8iEMUBsixXNx86u
         SRWtysfskOIufARv6BxUThKCuMTgcJDSgMPARHRGoCRMfCrjUoIMIY5vbDOGjzTcPRN7
         zO9IntTlMkZKro3XUl1+VKubabOrcIdlVITdWjaxiCbh3XDvMqk5ZQ8HYBYaYo+wVS5q
         DZkw==
X-Forwarded-Encrypted: i=1; AL+hErHnQODfLR+S9XMQtbWbrxqdK4te9Fl08GNWHLKN50gvfXDEmcG5su8+PKwBZB0Dxeskk+yOk2bUtM7u@vger.kernel.org
X-Gm-Message-State: AB4q+uHynQDh0PLok96WSP9L4WcTgVuut6JxM1OAkhjAA8BKbDo5HNIY
	WIst18S4eaSGkYaVFivG7JnUCH5/IItXHFnSKfyAX7TfeM638O7jcV1u
X-Gm-Gg: AZFdTZcywniwswORglZNVuEbnwKj7Vqn8LFHfsORRX1u7WcUaUK0/J7yb2qgzlKyLhK
	N/ejqLDDnMtsURkOCWAu1RPA3kjacvvmpWkOWPW3X5mx77/sKWEDHxWZOcTZse3x8jRUfevJhwE
	AFinrQAAqwnhURKTZaPwI1GEq1H2D3GbpG2N4Kn3Fw0NoYi2mellTQUoKT329LCVNLJjEh2GDfa
	3NlTxzpqaKgfa4k0/WYmw/bQ3p3kJEg8IDM+sT/VZnwM7IqpMLlqIYmIm3MaI6KyZiKDWudBwGi
	z9hdweI6e5xbPvUxXOU9djK9mijL5yp6ItRTMeQxmDaI/bYCvoB3BA9zNAcRhoPAsvVnYnHrwfb
	Hx1oCGQydIRrV6agfFo9bFF0kRNwbnix2d3gmTrzjne6HwFK+LOh5hsYcm+YnQSXbC00xCWphne
	3wetMmA0mpiNigBWQqJd+kGDM2OhRFjmG75dBTT5JKsr16YK2izhhJXHueBzdjlkOYiH8SOINnN
	+I6BtHqJYlcopqF/PN9KDTPHV3cjvgeo/c24guwcG67nPoJK8SsvG4klQ5erNXOqDPZlpOxw9WT
	lVYFQip/us5lxxwrhYhWB4PjqN1SsfeiXlhqOO17WK4kj/YzaoXKyoj0Sb4f8ESlFlRXPAIrlt1
	TsKlRNNmh04bZidj3y15NyT3bzYSm1GFhOAtR5AxJtojX+TZz3AtToRMO0Mp1bcDJj7NogKfERn
	3bxdijk89Y6BPdHg==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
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
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


