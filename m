Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75EC606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 02:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RihKh2Fw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqZ9J3shyz3bQq;
	Thu, 17 Dec 2026 13:14:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.195.24.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797473668;
	cv=none; b=JSPC/uKDvz6QLut3G1qeIXVe9z76uC8m49hjUj7LjyUVahwUnjIarPi2HfAq/yRmyfhPm/frxdeX9JEytJq4vqjsZRcnX1du6yWl/lQFRQp2QO3JUirS+YerTRz7XQhGkMuhPT/m+SbUwqOOe/nHBoyDmOoHXla3LqFHOiWbZdTGSZgMLITxUr+1/BVk6mFu/tRE1cAd9uZ7vHtrUMjGJ3ODCcGh1cgxrrIc0qsuuixDGyTfONpuP8CBrnASBzv56PSVD9NcMmil+hRjrV0NRbde+sF+UJpJ7ExEevKPvXNGMUclWhju+AU59JzmD/LvFOBJMmtod4SSI8P61wt4qg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797473668; c=relaxed/relaxed;
	bh=NSQkhB48PGtpGPLSDrdE6PkY9Gos+jMezcJ2kiYFm6A=;
	h=Message-ID:Date:MIME-Version:Cc:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=LOwk5ut59hQdE8hbkxLcN0m8mydr/d2+H0Rm9YpDAR5+l4Ug+Iv4ru8E23VUiwhm55vJnvG6MAboC8rPyzfQNNFmerzm6henj7Tg8WoCI8ANCFI9q5aoSeMZDTSp2up4QE8wS+bFp4P79qHzA4XMpvv312KVxlbGRFUau1kX8phSIt/ODvl78kuhopa5T+OUOPMeRPtVhCCtpeF0BnNvtnOc+3r1zSr1wJYyfKCJ8U21PDEE3GB3VevUoSsgwTOGgYYCWZmaRlScGbNIFuSdQ88Jb8uf1Chk6zxuzw9dygyEMzdd/J190oWbD36D5MS0AkAJa7MZa3d96p9EBi+Deg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com; dkim=pass (1024-bit key; unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RihKh2Fw; dkim-atps=neutral; spf=pass (client-ip=45.195.24.31; helo=mail-m2431.xmail.ntesmail.com; envelope-from=shawn.lin@rock-chips.com; receiver=lists.ozlabs.org) smtp.mailfrom=rock-chips.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RihKh2Fw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=rock-chips.com (client-ip=45.195.24.31; helo=mail-m2431.xmail.ntesmail.com; envelope-from=shawn.lin@rock-chips.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 304 seconds by postgrey-1.37 at boromir; Thu, 17 Dec 2026 13:14:24 AEDT
Received: from mail-m2431.xmail.ntesmail.com (mail-m2431.xmail.ntesmail.com [45.195.24.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqZ9D6DcXz30DH
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 13:14:24 +1100 (AEDT)
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 713962ff6;
	Thu, 17 Dec 2026 10:09:10 +0800 (GMT+08:00)
Message-ID: <a1886f88-1cba-48c2-923e-8576f7f9df6e@rock-chips.com>
Date: Thu, 17 Dec 2026 10:09:09 +0800
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
 imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
To: Bjorn Helgaas <helgaas@kernel.org>
References: <20261216220523.GA2712664@bhelgaas>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261216220523.GA2712664@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa281c2b19a03a4kunm9f13638d5c9d6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk1IVhhCHk5NGUJKT0JKGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=RihKh2FwJ3Dwkjg73nfDoaD1/SU3SXzUbMx/UYVSjWyoTT/GBvLkRdfh+2l17+SMs2xfCI+2tmjWAWXdmw9i1VuidzjP5XDOE4JkdrcGtv5zoF5K882mg0mtmuL9M3TnHXGifwgcgWHGqeYkWrlb7jvSx6YgNz53xKJtkzDxDAI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=NSQkhB48PGtpGPLSDrdE6PkY9Gos+jMezcJ2kiYFm6A=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bjorn

在 2026/12/17 星期四 6:05, Bjorn Helgaas 写道:
> On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
>> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
>> callback but ignores its result, so a platform that fails to send
>> PME_Turn_Off still has the link brought down as if the handshake had
>> completed.
>>
>> Turn the callback into an int returning function and propagate its
>> error from dw_pcie_suspend_noirq(), matching how the generic
>> dw_pcie_pme_turn_off() path is already handled.
>> ...
> 
> I think these can be simplified slightly:
> 

Sure, will improve it later on top based on your suggestion.

Thanks.

>> +static int ls_pcie_send_turnoff_msg(struct dw_pcie_rp *pp)
>> ...
>> -	if (ret)
>> +	if (ret) {
>>   		dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
>> +		return ret;
>> +	}
>> +
>> +	return 0;
>>   }
> 
>    if (ret)
>      dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
> 
>    return ret;
> 
>> +static int rockchip_pcie_pme_turn_off(struct dw_pcie_rp *pp)
>>   {
>> ...
>> -	if (ret)
>> +	if (ret) {
>>   		dev_err(dev, "Failed to get ready to enter L23 message\n");
>> +		ret = 0;
>> +	}
>> +
>> +	return ret;
>>   }
> 
>    if (ret)
>      dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
> 
>    return ret;
> 


