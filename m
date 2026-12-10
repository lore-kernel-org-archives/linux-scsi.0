Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869674;
	b=3pAgCzDZDkqIytYZjSZ3JOOagHI6v6Isy4YvgJJ85fqRdKm8c9UwDolcx2de4Osikzro
	 ipDnBJ4OqEgejqSF0U0tdkYqP6ZgWBlTNjfaYlDmOtygloFLdE41bH9jzQh7qFtpmohVg
	 OspJvNt81ba2xussD5uw3GqnFhEOcWpmdg1M0iVT/2DbMXg1vgyaPqZBs4HTiE2AKQH3U
	 WnSIwIhGugAeu79NxQHJHoBEMkaGZfaPtnLLB7Zmq8xlok+yL3csJJ5L5u4WFajyXRB4F
	 tFGbRzBxTbNCx96Xz3BlRD62s0xK54iIx6T29I/Hx5UvAWldYCD25bcwdqvPg6/r8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869674;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PNQaJQmWqOZe8TEF7vNbuS4L5o9Gnh+WOed2+Gn+wJQ=;
	b=T8XGvp1PThB5Q55zts08wWNpqPyFxHAwbcVArSLmK1nmbiDNmwfurc550lmbuGJKwTzV
	 oOn7Uz8noqpqYNZCH18OLCnuLHMQVa2SadX4FbsdJdD5+E8v0MGnDYeXC5g5MUEgIwv4a
	 suFBEUDabwdMZ2AuZBWO99ngA/1XrOrd/qQoK71xUbZU3s3+7kiX/nz7NOLhdvVZllXe0
	 zMbZeZCRLCUrV6O+/0z+vC4sIEEp36Rl9BS+VMNWdGYFVMaa22rXS+S5tg40e8VjvzBQW
	 4Wo5d97kx3koTenw/p4jbJH3FtT/yq4oYkbzMAUya2inFac8xNackxkn7C6GnXu7lVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEnQZAjl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E36606A31A;
	Thu, 10 Dec 2026 02:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEnQZAjl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801441F00A06;
	Thu, 10 Dec 2026 02:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869674;
	bh=PNQaJQmWqOZe8TEF7vNbuS4L5o9Gnh+WOed2+Gn+wJQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GEnQZAjlkRyQb1AUutqpczUR15Q9B0gwF5fEuLyPoTS4JnU0MBPF8/XvWkj0MXl+i
	 BU83vrYbdklqwz+WQ5gtT/e/E4UbldMfjoXXwBsSxOEE/HgIw2GDlWvgUxP3U2WjDX
	 8DVN7EaFe16RV/eBJgF2DkGJbR/tYgOcdQmKH2Ep8cp568e6s6gL3FcLNjLA6l5B1u
	 kGm0FQVxmIFeYd9zkgogu8NJSzZgdPeb6pCY6hH/QgVLSWr/2psqmzKWl7t+46bG92
	 SvrE0UX+oXqWE9LEvdEYJenLsywzXUV8DZAzDBwHRd01sruQV5iJwsJzX+hldRM6ed
	 maZ4UHniXiIFw==
Message-ID: <7c19f6d0-7c40-46a4-be5e-af0cc4ad9792@kernel.org>
Date: Thu, 10 Dec 2026 11:27:52 +0900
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
Subject: Re: [PATCH] scsi: core: Fix cdl_enable sysfs write reporting success
 on failure
To: Nick Spooner <nicholas.spooner@seagate.com>,
 "Martin K . Petersen" <mkp@kernel.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 linux-scsi@vger.kernel.org
Cc: Niklas Cassel <cassel@kernel.org>, Hannes Reinecke <hare@suse.de>,
 linux-ide@vger.kernel.org, stable@vger.kernel.org
References: <20261209181739.10532-1-nicholas.spooner@seagate.com>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261209181739.10532-1-nicholas.spooner@seagate.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 03:17, Nick Spooner wrote:
> When the MODE SELECT command issued by scsi_cdl_enable() fails with a SCSI
> error, scsi_mode_select() still returns a positive SCSI result value and
> scsi_cdl_enable() passes it back to the caller unchanged. The positive SCSI
> result ends up being reported to user space as the number of bytes written
> since sdev_store_cdl_enable() returns any non-zero value it gets from
> scsi_cdl_enable(). Therefore, the write appears to succeed even though the
> CDL state of the device was not changed.
> 
> For example, attempting to enable CDL on an ATA drive while NCQ priority is
> enabled gives a zero shell exit status and no error message:
> 
>   # echo 1 > /sys/block/sda/device/ncq_prio_enable
>   # echo 1 > /sys/block/sda/device/cdl_enable
>   # echo $?
>   0
>   # cat /sys/block/sda/device/cdl_enable
>   0
> 
> The failure is only visible in dmesg:
> 
>   ata2.00: NCQ priority must be disabled to enable CDL
>   sd 1:0:0:0: [1:0:0:0] Sense Key : Illegal Request [current]
>   sd 1:0:0:0: [1:0:0:0] Add. Sense: Invalid field in parameter list
> 
> Fix this by converting a positive return value of scsi_mode_select() into
> -EINVAL in scsi_cdl_enable(). Negative error codes are still returned
> unchanged. The only other caller, scsi_cdl_check(), ignores the return
> value and is not affected. With this change, the example now fails with
> "write error: Invalid argument" and a non-zero exit status.
> 
> Fixes: 1b22cfb14142 ("scsi: core: Allow enabling and disabling command duration limits")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nick Spooner <nicholas.spooner@seagate.com>

Good catch! I will check the cdl-tools tests and cdladm because that should
have been caught before but obviously was not.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research
