Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699880;
	b=jVtY28yCytyvXiA+68AWufv8Ipiky5fAzragzulja5/YhOA1mJHZFqMOdmIRG2tS5qU4
	 AUvhSwE3b+1CgHtu3gkXaLFTALujK+xrtQRTpvGoFKdGeq8+ZfzZES+DWSIBPm05mx7Fw
	 MthrBgSV1oSGcSsdZ1eLZra/JErCzVrgdU1/jJqSdqnnowMQMluEozEalcRfqeLIHPDIt
	 Y1zOJAy7P8hf4AH0HFEKsBaSjCtDBzGuy9o+jZYgRwZpqclh2Msg2/QR4/dP+wCbI5HQ4
	 mMrxM1Z60aLJQMn25c4+RcBQSvMY5HD/f24Dj8GunXc3y7wETdd08NZemxY/i2jOPOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=rhYo7PypfU3Ks9CBjhYPAYYxEjBKTryeDRgFEy1s8dc=;
	b=1MEZJ9QNDdkBetFtHyNUYNKfrn9lPPEvV/VQVG137sTq3tg7hB/3hNVxilB+GMQyMUbN
	 Ldywo9/lPkZ1m5rQX+6rY9Wp/D6RO0xdNz6k/x3JRxOpHbIcBOZ/F4oyr1U98abT4r624
	 0e2VjCZqBw1nCTTRz4MSRHiFOu8i4IlNo8wBXrpP5eygO6d8qmW9+zalsaLutchBhqugx
	 1nK6iiFFSbrQbmYGIpo6FHzfcLHwecVShZrKlfKNxRhXeSc18yjDnjv4vnUaZ3/vKy9um
	 sgtNcQol8Pd0hxg+BJi5iUKrVfSYP4vBd1G6tb3PQ0gf24ds4f2w+2vO7qnxYtFXXvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="k1aDg/rD";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92803606A31D
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 03:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92803606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k1aDg/rD
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a32576da88so2418524f8f.3
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 19:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796699879; x=1797304679; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rhYo7PypfU3Ks9CBjhYPAYYxEjBKTryeDRgFEy1s8dc=;
        b=k1aDg/rDgkoCNAtDPah5q79g/Qbyv3pzo0SLsyk9/pvcye1PHyLP8+E+SAlZW8wKTj
         25djZtgZ9GrQf0QLfyNAcX/6hw89uTqOjine9z3DOWEInhn8d6h7+9QYxl7l3aShcV3Q
         ZIgBfl6muoMcpVOnLh584R5oZINJ05UE7rM4I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699879; x=1797304679;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhYo7PypfU3Ks9CBjhYPAYYxEjBKTryeDRgFEy1s8dc=;
        b=2EBRBh3ji1aV6NNO4355FDngo55SrZ3YhC9Do4xUG8qxPpO9Ptjwfatg0/xSi8Mxpa
         egi0cH9EYfj7KMVcZIbHbb7e+6Z+nlreGvkdlhK4gYHuNJ7LpB64l2B+JULdEO1FjZ0A
         rzcvIjG6IV9tlSx6JtCvsOtLkdu9/asaW7GMhWV3WVqXgvF91f/vrQxt0RBps+0dnseo
         AL+yVHdw4tCuBOnJrvFK5lwyhF6bAvzCQ45IO4X0EZcNFhuE0/v1gSx1Tnru/qqTgTPO
         vCudI1gFcnPHYCcYAGPUUMK26Tpmi5rDaLwXzhJOE7lcxF5gd0RCDHBX/CNThzqfoaoy
         T/qQ==
X-Gm-Message-State: AB4q+uGWcs5y2VVjYGdWxRZ4qKRRSHBTQYoe6ANZVoi9FK4zWxKnmqF5
	Lt0mhPppbaB3+rJB+5Dr/zZ5tnSemkMtmscXMvJcel+dzdcV42M+Kbj6lKPD0IAQGhllm+1zUVj
	VcSBtJvk2c/Yw8wk=
X-Gm-Gg: AZFdTZfrKHGlW0Ii5e9cvLUKCpaX+RADcDYOPk9iANqpw/hz+Hj55TWfMYpqt6EZ4KP
	ZttUgBi3sJjEVoFyxRFrExG4ACG4oSOfldYSsmyN7gyTKgxYscdPORyTFSnaQWI486mE6V9PEDT
	v00hG7PSb6uW5BzQgtLrmAKEgRuDmRB0gZU9fze0nxg11SNU7IpL6w2qmHLGaLN3SEU3fpwGC9Y
	ibXI4tqjWa5NCjKs+LJg7RWjatQicYjTTk9Rkptb8oid/2wK7smK7yWkqDIDBMicbXDOyHrnWkS
	E3n66ICLngoQaE5UpSl0V9bvNaEGoANxwtOOLN2U+nm5dwR17DNBSjR/+jCktvBgFwfhISBbpA7
	qbe0jwrvsinjt7LGfl9NNMnhlIlRxZbULsCdF0bHOtgxQNZW7wMpeARl+0qA0+zWGnayQyEMMKu
	zQZxwzTl2Ym99C6OLW42wH0pwkMqnD5a/GM49t7gsl6qyDtlQoXlvGVaprZ+DWtKAMAYRLrOL+u
	rqjTcmLgXacPLG9FwCtaFwgQGGP6u2kVZ+ORA5k5O3qvpOlxi6e/lje5IgINeMZZs3lv+3SzNYf
	XBcQyInxnavG3tTlmpddY2ERHPBegomf6/wlpEYlTkQH10JZJjGaoklydYCuB/U/RFqrP65Qbh/
	39ta7ETwfhRwP+ItwdiFe4OoQvfZ0SCJlsiN8Vg51LtKBOc2miRxrfBkkMSCNEZLE8Womi1v84+
	sMH0pZJRQTVasp0gv62weD/UgR+yIYy1JIVsgm/VielDedgCxojuLu8hP7aYaa
X-Received: by 2002:a5d:42c8:0:b0:4b3:e605:1654 with SMTP id ffacd0b85a97d-4d1ead4fa73mr19982511f8f.52.1796699878616;
        Mon, 07 Dec 2026 19:17:58 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm28712510f8f.18.2026.12.07.19.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:17:58 -0800 (PST)
Date: Mon, 07 Dec 2026 19:17:55 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH v4 2/4] scsi: sd: Don't use WRITE SAME(10) on devices
	requiring 64-bit addressing
In-Reply-To: <sashiko-outbox-253136@kernel.org>
References: <cover.1796609223.git.chris@chrisdown.name>
	<f682ea7c8e3da2665b4d2e8d84d43fe6e05fa136.1796609223.git.chris@chrisdown.name>
	<sashiko-outbox-253136@kernel.org>
Message-ID: <axd247vcTs3qk6rl@chrisdown.name>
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
>Can logical_to_sectors() perform an undefined negative shift here when
>sdp->sector_size is still 0?

It can, but only because sd_probe() adds the scsi_disk device before it has
set up what the attributes use, and that isn't anything specific to this
series. So if that needs fixing, it shouldn't be in this series.

>Could a concurrent sd_disable_write_same() bypass the max_ws_blocks check
>and leave stale write-zeroes limits committed?

This is the race from the report on patch 1, which I've answered there.
For the check to be bypassed, sd_disable_write_same() has to run between
queue_limits_start_update() and the check, and the requests that don't
fit are then failed by patch 4.
