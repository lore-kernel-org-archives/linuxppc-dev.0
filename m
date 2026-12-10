Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D771606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 01:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MEVJ2WJ8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlFGt4kf9z2xnh;
	Thu, 10 Dec 2026 12:19:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.224.82.13
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796865558;
	cv=none; b=Cr0Fa2oD7rUQ9OOuqlZswDGz06GRm4akO/abjvhAYzndTxpo/AOUEzz6B+oD4s8xoYwg9uXs6drQFh37bxxxhQr2uQGx2MvYJg7bTTCq3s3E2XuCCPhPWIaoxmXmZkc3HIL279V1kH+vbmGH2SrGDX6HDbPZIm/Zrhh8NSJHfbOWgJQDSkJh+dXwG9uQ3oeeRwH2M/9CtN5iyXadBppFpiLToUlsNTTFE3rZcsNv5VY1Zl8/KojtWh+TJ1uk9ax43i1Z0u83wuecrmrIUDYSW2crK8IDFY4VtJWenWruDwZQzXeSY6+++z+TzVU/9DNZ04UQkNgIfPhxLA7HnpY34A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796865558; c=relaxed/relaxed;
	bh=7myx53k8zXO+Cx0qdxje73d3MXG9iYDW33YY9wWuCrA=;
	h=Message-ID:Date:MIME-Version:Cc:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=IlPiTN3UXRhDYKu2B9fCk+kqq+K4ARs5rVq3s/speT4bQWLGCIFf7vkip2X7prcx+rmXi2OIywHkoYhPmTHcubQAPbQAo2wbWx8XU1h1pc5wzkyUjwH0QnXHq0rAtBe389l4C6rJ7CYJyGtRNBoqatBEDDvb/tc9hu97UcpgM52VqDcPHtUqcEEspfu4vSamD2UVPKfafRI6MFN+/Ufi4gUwyrpF0/w9jc6KRroZi9BIbthyfYXAWJpf/xvkbJ28ydaSEK1bfEIttO/XldjJY/AXCGGEickebV+0mGLkvx5YLvxnSwdWICQwr+jp+t9fBpHTpg7ZJBdOU+4o+DkKSQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com; dkim=pass (1024-bit key; unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MEVJ2WJ8; dkim-atps=neutral; spf=pass (client-ip=156.224.82.13; helo=mail-m8213.xmail.ntesmail.com; envelope-from=shawn.lin@rock-chips.com; receiver=lists.ozlabs.org) smtp.mailfrom=rock-chips.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MEVJ2WJ8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=rock-chips.com (client-ip=156.224.82.13; helo=mail-m8213.xmail.ntesmail.com; envelope-from=shawn.lin@rock-chips.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 303 seconds by postgrey-1.37 at boromir; Thu, 10 Dec 2026 12:19:16 AEDT
Received: from mail-m8213.xmail.ntesmail.com (mail-m8213.xmail.ntesmail.com [156.224.82.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlFGr0JWgz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 12:19:15 +1100 (AEDT)
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 705e24cbd;
	Thu, 10 Dec 2026 09:14:05 +0800 (GMT+08:00)
Message-ID: <9e980b9d-5f94-40d7-96bc-9d7751f958c9@rock-chips.com>
Date: Thu, 10 Dec 2026 09:14:01 +0800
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
References: <20261209235701.GA1694774@bhelgaas>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261209235701.GA1694774@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25d83c09d03a4kunm7d08732d10db9f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQ04ZSlYYTU4aTRpOQk
	pKQ0JWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=MEVJ2WJ8MBGGoSDiI0df5+rUujV2Q85MkPIDtC+fhX6NT/Bw/aQQJDgNR9RLcr2EAYuZJsXax9Ox1dFcotbbvHITne+o2kVoPO7qDZL0BAMkJuBxo6cXq8K3f1h9gVATWtV7r4GEjaqSOOtmr/ObLO2Meco7y2A3Nsk5vra2xJc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=7myx53k8zXO+Cx0qdxje73d3MXG9iYDW33YY9wWuCrA=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bjorn,

在 2026/12/10 星期四 7:57, Bjorn Helgaas 写道:
> On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
>> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
>> callback but ignores its result, so a platform that fails to send
>> PME_Turn_Off still has the link brought down as if the handshake had
>> completed.
>>
>> Turn the callback into an int returning function and propagate its
>> error from dw_pcie_suspend_noirq(), matching how the generic
>> dw_pcie_pme_turn_off() path is already handled.
> 
> This tells me what the C code does (propagates errors).  What is it
> telling me in practical terms?  How will a user notice this change?
> 
> If the PME_Turn_Off handshake fails, we previously ignored the failure
> and brought down the link?  And something bad happened because of
> that?
> 
> And now we don't ignore it, so when the handshake fails we *don't*
> bring down the link?  And what does that mean to a user?  System still
> suspends but uses more power while suspended because the link remains
> up?
> 

"handshake fails" here doesn't mean "the endpoint didn't ack".
The callback only reports whether the controller managed to *send*
PME_Turn_Off at all (Rockchip step 1; Layerscape PF_MCR_PTOMR never
self-clearing).  A missing PME_TO_Ack or L23-ready is separate and still
non-fatal, just logged, per PCIe r7.0 5.3.3.2.1.

Old behaviour: the result was ignored, so we still did
dw_pcie_stop_link() and completed the suspend.  The bad part is that we
then power down the RC/link without ever notifying the endpoints.  On
these platforms the RC may lose power during suspend, so endpoints that
never got PME_Turn_Off see an abnormal link-down and may not come back
correctly on resume.  The user got a "successful" suspend and a broken
device afterwards.

New behaviour: the error is returned before stop_link/deinit, so the
controller is left untouched (pci->suspended stays false, and the PM
core skips resume_noirq since is_noirq_suspended was never set).  Since
this is .suspend_noirq, the error aborts the whole system suspend: the
machine stays awake. It does not suspend with the link up and burn
more power.  The user just sees suspend fail.

This also matches the generic dw_pcie_pme_turn_off() path, which already
aborts on failure (-ENOSPC/-ENOMEM).  Happy path is unchanged, and
endpoint timeouts keep the log-and-continue behaviour.



