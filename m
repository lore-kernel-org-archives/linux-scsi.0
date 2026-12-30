Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625156;
	b=IMgWlCtMXdLZUAmjj+2lGRKcbfk88CXR8Mc8Ao+8G1KJKbi0AGeo82vP22VDZLbsnHYu
	 D1ea0FsRPIceCKH5+J29nfKjo31moqMdSLZrO6r2KoKvuT/8x4eQ4xktxXFaLQD+vWQeP
	 zh8CIoJYt9ZRC+8L78zZmz+nI1QsLwb8pcAAhVjUvHuahjgORakEq//RZOyFNAE+H/rtk
	 rxH6omue3uUBLLslhFHQC+R/roBOZwhcHVJIGqPoT9zwt/asSXGwh9swJrqKUZgIKg1O4
	 G7CB8g0PhlHsbkWy48dn1ccwz2ujyNnd0U0yUcEIVx7e73WSYeGzYg0dUeLjR/wDHYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625156;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pmzzvw3VNpao8q/I+zjiJVHrxJHNoLM1p4zJPLM3sD4=;
	b=hzhfiyKaIpGQ2ambdX75jRPZpMz365k4Nyt8qQsOl8kxPp9Ov7G1JWjQ6nxeblvYMwpB
	 gorWXa6bCSDssBdYLvr7/4tmxfk+KTiyKTfQcTRjQYEdbfPB7+vDaZk3iWuki6wn+6KHx
	 VD1UULmPvyRB7qsW34QdM7l58FKhaDt0RQxeOw1bdJyLME8VDO8kKTEtcdR13eh+mmgXu
	 X/EtW1ksJdAGdZ9s+XECF8q2Dl8kWC2m6a2I6RN6KeYw78HgoeNY7r1VxqK2at8JqdXz6
	 +VRD2UYo+jy/yLn4h+EYyKI0/zKzHdiI/QBhHbMHXiAUsT1bWHVS9HmCUjzFK35Fwdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyAD4PtK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582B1606A31F;
	Wed, 30 Dec 2026 10:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyAD4PtK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B761F000D9;
	Wed, 30 Dec 2026 10:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625156;
	bh=pmzzvw3VNpao8q/I+zjiJVHrxJHNoLM1p4zJPLM3sD4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OyAD4PtK2xwlx36iXPy9hB1GrwOzhmvLP5KxaW+AiCU4EOvWunTevOkoaxBUMjoV+
	 Z/Zsj/Tk0mcxAZsmhMM5FcfAcs2xlg8tSkU6QmzXAnlAkylrForvNDC1FiQltY/PBw
	 BoIH7c973ip7Q12DqxJTLIBC6p3QOdzoWlX8Vt5aJPguSTgdl/eDLSPslxwLbEcJiR
	 dY+4QEzhsT7+/XI1YUnXEpcLBh6sKCWSKWfylPe6bJP3t1UaD1LXHs5iddoXzdcrPT
	 krX+F5kyFG6vkXpwgchZFI9YJw0oamvUPfJex0/HnAgpSoh1rRp7vPEDSl84zkxQL8
	 WqJ4T3o0nZu6A==
Message-ID: <236a8585-2b78-48e5-9ebf-0eea9b8ad00b@kernel.org>
Date: Wed, 30 Dec 2026 19:05:53 +0900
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
Subject: Re: [PATCH 3/5] scsi: leapraid: Use LEAPRAID_SCSI_HOST_SHIFT
To: Dongdong Hao <doubled@leap-io-kernel.com>,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: hare@kernel.org, yjzhang@leap-io-kernel.com, kezijie@leap-io-kernel.com,
 baikefan@leap-io-kernel.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
 <20261230083443.464248-4-doubled@leap-io-kernel.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261230083443.464248-4-doubled@leap-io-kernel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 17:34, Dongdong Hao wrote:
> Replace the hardcoded shift value of 16 with the existing
> LEAPRAID_SCSI_HOST_SHIFT macro to keep the host status encoding
> consistent throughout the driver.
> 
> Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
> ---
>  drivers/scsi/leapraid/leapraid_func.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
> index 6bc95b367929..aa943bb2836e 100644
> --- a/drivers/scsi/leapraid/leapraid_func.c
> +++ b/drivers/scsi/leapraid/leapraid_func.c
> @@ -591,7 +591,8 @@ void leapraid_clean_active_scsi_cmds(struct leapraid_adapter *adapter)
>  		    adapter->reset_desc.adapter_reset_results != 0 ||
>  		    atomic_read(&adapter->overheat_desc.thermal_alert) ||
>  		    adapter->access_ctrl.host_removing)
> -			scmd->result = DID_NO_CONNECT << 16;
> +			scmd->result = DID_NO_CONNECT <<
> +				LEAPRAID_SCSI_HOST_SHIFT;

No need to reinvent the wheel:

			set_host_byte(scmd, DID_NO_CONNECT);

and everywhere else too for any status.

>  		else
>  			scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
>  		scsi_done(scmd);


-- 
Damien Le Moal
Western Digital Research
