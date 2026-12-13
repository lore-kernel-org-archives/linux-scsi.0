Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187370;
	b=GaS1AlEUWyFXtf9UDXVnF9v0xvMBYf3BtBnLYIQ70EGNNFQ2arYo5rSJOj3LQriM9l3o
	 TrNZaWbxkrx45bVYB50WvU2/xkjswA8PFcQI7CzwFVxdZeD7IKDayD9PaLtOt6DYUzQ2H
	 4QeqwiUQfFMyODmRRLQHlRU8bplwraPyC3ozK9P68ALvLaqEQMshm2rP1zHiRKOdvaT2H
	 czIQRpzQpUGfXrf0p2FXLi0z4Dl0nlf5B5unSH0mPeNXqqdaFoSLfizNLIyQgiWA+c+rN
	 /t1EFnSqfQrbvSfKbDVX8qS8yyLh8OMcVtyNIiMABYdCX3f8BwESOt88sepOqXIPvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187370;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ALp5uZXV3MsX9skaPZYEakqHu+3jEWeVxKmUkxgYWYM=;
	b=fp7oeB3SMqbdLKVmM1BBOqdqakXE7l5J+313/MXJnjXVK6NX1GsWZ47ya+XMwMkegbuz
	 UZVsNR2M0yWcfp4LZaflKVKdsAN0N/AKw5qA9z5HdL4SAtuatzYgSuw5AMrWD8kztUxAd
	 TsNtk2csBbIbyqGBzu0dSM9IH/jIUyYkJqDR9CGMVWGoNcD1ckL5OQvTEcColtdXwAgDd
	 4WRWIu5l4L6RUb391R1gA2X+/iHlydFQZF3bCwtBM9w3Spt6qItWs7GrRw58YDWJVwhGO
	 I4BCXOW+FZfJMtPTpc27sIp86B8PUdA9AQtk0tI352ebC/cLA9HdJoGcvRdRTy7MHWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R9IHScGz;
	arc=none smtp.remote-ip=95.215.58.14
Received: from mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4572606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 18:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4572606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R9IHScGz
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hmPDk37M0S10PTlGLRMzQ3jIH+wBOMWX5KldYCyUxdk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797187366; v=1; x=1797792166;
 b=R9IHScGzSrTisrQNX+tqM8MEafgubi6LtDtwqIjcs7jJZgsPEHHfxq6MX/x5kO79zVa5FT4G
 +rJ5uCV03i4iSDDxkBm48iaRYZ+zCY9Ok6fKYlSidDwiwKSwHsD3Me2CjUOVVI+CfpLikRRHytA
 U2Ja6i++2JuV8h4N6ZIMMVrM=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id c885f1b057550cf9;
	Sun, 13 Dec 2026 18:42:46 +0000
X-Mizu-Trace-ID: c885f1b057550cf9
X-Migadu-Flow: FLOW_OUT
Message-ID: <3a9f296a-f432-45ab-a9b7-f4337a35b0b3@linux.dev>
Date: Sun, 13 Dec 2026 18:42:45 +0000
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
Subject: Re: [PATCH] scsi: sd: Drop signedness checks on freeing disk index
To: James Bottomley <James.Bottomley@HansenPartnership.com>, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org
References: <20261213181248.248301-1-john.garry@linux.dev>
 <83dbcc70f4dc466baa9d993e3c5014cc22482fc7.camel@HansenPartnership.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <83dbcc70f4dc466baa9d993e3c5014cc22482fc7.camel@HansenPartnership.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/13/26 18:18, James Bottomley wrote:
>> --- a/drivers/scsi/sd.c
>> +++ b/drivers/scsi/sd.c
>> @@ -835,8 +835,7 @@ static void scsi_disk_release(struct device *dev)
>>   {
>>   	struct scsi_disk *sdkp = to_scsi_disk(dev);
>>   
>> -	if (sdkp->index >= 0)
>> -		ida_free(&sd_index_ida, sdkp->index);
>> +	ida_free(&sd_index_ida, sdkp->index);
>>   	put_device(&sdkp->device->sdev_gendev);
>>   	free_opal_dev(sdkp->opal_dev);
>>   
>> @@ -4698,8 +4697,7 @@ static int sd_probe(struct scsi_device *sdp)
>>   	return 0;
>>   
>>    out_free_index:
>> -	if (index >= 0)
>> -		ida_free(&sd_index_ida, index);
>> +	ida_free(&sd_index_ida, index);
>>    out_put:
>>   	put_disk(gd);
>>    out_free:
> Might be worth a comment so we don't fall for an AI patcher putting the
> check back again ...

ok, I can add that.

Cheers
