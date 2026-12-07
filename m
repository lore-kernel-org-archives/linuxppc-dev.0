Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB7D606A330
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QY8aJQ0m
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjmdQ6K9sz2y2T;
	Tue, 08 Dec 2026 02:45:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796658314;
	cv=none; b=jKOTipdOFZPJGnOQW5DRuKYXoz3xCEHyaddkr3VGQLttOHOz7l71EcStVhqAkOeRoHdWl0dAywErLM6yQH5XhD9j4k21ApKSfGD9U6Sz4V1qEjoOVLWly6w2sqCLxsL9Y/wxsidm1v+qA4tXMX53jYxDBH5IDzJbRToVas6QFfhYmyiQX7uQQz+ho8uWe6IA+eDJAxV2AQpTZPw6klFZvsy8rJBf7oSJ9rx0g5vxDUCrYgrpjHZ5B5ex74K9Wdy9aJ1heYH8GCi5b6Uzvoh4WMWlVV+Gv+/ac7CxHjKYRsDjQMKtlsy5RPVeyjVZHvPCXT3AOnPyCIWZNrp4ug0TUw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796658314; c=relaxed/relaxed;
	bh=7/SOPGYu9AsjRV0gNEhMqtLmgNe/QOugLjWPTyGyCC8=;
	h=Subject:From:To:Cc:Date:Message-ID; b=WiM53huYe9Ml/dlDJ1ITd6uwN0K3SkU6++YHbYvuLk9qO9dKrtTGdcRrKFlnEOD4fH8RMuvvrVVVOpkHNUQDemrV0XEEl6b9CtesKSJnfXgd6kRnVHDVE6+dtuSO9WovuWk8hxMdJ2LIJYcfSholU8crhp36uUmGPghbRs6+F8TLRfBIQU899u2trQiTK/z/rNozGfoZqfbxG/GRrQBMCXYNEbY9rspaC18Pp3MkqPzsIJGBIS0UPAah2r+L7lWv9hJSq6TQYtQZmOlB7GVW/a/wEJdfHUE0S3ayckH/Jd5syQzRZ7by3kaeQwjsGtkUWoq8ryN0j5B7VSRdC0TrLg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QY8aJQ0m; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=alexguo1023@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QY8aJQ0m;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=alexguo1023@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102c.google.com (mail-pj1-x102c.google.com [IPv6:2607:f8b0:4864:20::102c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjmdP6YSdz2xLh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 02:45:13 +1100 (AEDT)
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1835641a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 07:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658311; x=1797263111; darn=lists.ozlabs.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/SOPGYu9AsjRV0gNEhMqtLmgNe/QOugLjWPTyGyCC8=;
        b=QY8aJQ0mmRoFC/D1KFjDCefA2JVTlXt25huvEIBxaaoXvJrbJNvIUTjPWXkw+ELJP8
         TSU9HbszWrUvO4YJgAg2HajMUT0BYIlxHnMuC5WI6Avc5ui6eO2KycQG+lIHjm92Hjs3
         H2YOqwjNQuq1hPyFgJG9Bu9wywnUNUgr8F9p9tSNkYKqlarrwSIZGBFYbBykhwFdxyWO
         PC8oCEPDW/fka9BAevtUcr7AFsT2i3Wgjjm0jow33BeqeIHq41SKsXbBY7TUYdp4OwfC
         DyucVJTNzZWgp2ZGQ0JNQGucVUpbQ2VaKFPlKDYVOfMWqlWXvGcgmcOll7e+QhhKAjBn
         AUNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658311; x=1797263111;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/SOPGYu9AsjRV0gNEhMqtLmgNe/QOugLjWPTyGyCC8=;
        b=Hy2B5zeWH3SX/yXcA4VN77YfBLh0i6G/9ohgMqh47nqZH+InzXPuZ0DH5m4wKObb2U
         LuMiIUGFOBiDSJmcjf35M61h3OBiuV7LkA8A6nI5rWWCbHbTCRZHaPgHSGTDurn9A6Xo
         2+c/JpEm/SQOSHBJ4OHgZe9fJ7fBaRqfWkZtzsIce9kykCCquKWC5Q7CSEQledDuGPIm
         QNsyRe3mvOzEKe6bVBbk76LVtEDY9w5gPh0AATn0jbixzxLQwqgLO69z0KyCAcgJmbqD
         IucclFZ05dZoiRXKSLqTqg6OHzWjN66uXmxnJn2WtkyE+/Tss3PBJj2uT4PHuS7yE5RU
         cpMQ==
X-Forwarded-Encrypted: i=1; AL+hErGDnuRS6lOWZopYLuOahdyUq2qe+3sTt7gujMBVAk0vLkV/+eFzjTdDVJ41MgpI4ioors72MM+44xxkJwU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEfwl+/CWxKK1+l3FVONnFUSfz0TOTXd0BtVZpqVSm51yDb8FBa
	HEKZZnsaZ7aElmfHVa1xfWAEgC/qgjkf57qWhRcwUYVePJrSRfiePL30
X-Gm-Gg: AZFdTZdO12mbLG/cSYiiq6xBmjOxC73DsErew4+8fgq3/9ekcQT/IlghUCuEPduccGS
	qpxdCZ8wvQNfpwtXoFM9Wb7YBVWFxJbX8pyWCm296uGva626BxHWxfgxTk5WWxdrme2TAoY6vId
	WVqMWkKmjj2aSrKMxYE9WeINiM3X4KHULUqykWpSPPNn9KSuO+RO7z7eCCCw18mXhGICyR9YWxF
	Lpy07NJnUHe3nh5KHvGloDN81waFzWJgHrSfSNkgVfZ/sENksL5WDSo0G12k2rmBbi/3MJ2YL51
	WVQxf2/uSAq+oEML2Uzf/Bec4NCzrwmEnrHjkT9lzKtcHRROXeIBs/8ZlclQOaze/0P1c+4U/d5
	4WqSszi2YhrxUyE+Rf3XRhYL/0oXFmgVPxZP7IczJ2XilkBWkggu70QJGcuRhAHKG0/jfXV5M+8
	UZYYWc2G3LdlYINalyDtTrIVZHF6F8NVG+gkFndf5nhUoU1AlrR8nNKApFI1rLHDgTSMQVHwfA/
	hi4dFmE0Law6y91DJyYbKX/PVAbYLF8Ow3pjNk0ToDbSsLm8zI1rgHgpc+GiWHUqqiHl4mXsqKP
	v69Wds97a3bn09RoYAYMdNZZ2xQubA+jDwyLDtC3
X-Received: by 2002:a17:90b:4a04:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b5e06f12b6mr10915156a91.62.1796658310492;
        Mon, 07 Dec 2026 07:45:10 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm17409452a91.3.2026.12.07.07.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:45:10 -0800 (PST)
Subject: [PATCH] USB: gadget: fsl-udc: allow high-bandwidth isoc requests up
 to mult packets
From: Alex Guo <alexguo1023@gmail.com>
To: Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:45:05 +0000
Message-ID: <179665830548.1186489.14097977826009512891@gmail.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

fsl_ep_enable() accepts a high-bandwidth isochronous descriptor (mult 2
or 3) and programs mult into the queue head, but ep->ep.maxpacket only
holds the low 11 bits of wMaxPacketSize. fsl_ep_queue() then rejects
every isochronous request longer than one packet with -EMSGSIZE, so a
function cannot queue the full mult * maxpacket payload per microframe
that the endpoint was configured for.

Compare the request length with maxpacket times the mult taken from
the endpoint descriptor. For endpoints without extra transactions mult
is 1 and nothing changes.

Fixes: b504882da539 ("USB: add Freescale high-speed USB SOC device controller driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
Similar fixes:
  11fb37998759 usb/gadget: Fix "high bandwidth" check in usb_gadget_ep_match_desc()
  4250914d3a29 usb: gadget: udc: fsl: make use of new usb_endpoint_maxp_mult()

 drivers/usb/gadget/udc/fsl_udc_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/udc/fsl_udc_core.c
index 878d70b55530..b96eae462d5d 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -876,7 +876,8 @@ fsl_ep_queue(struct usb_ep *_ep, struct usb_request *_req, gfp_t gfp_flags)
 		return -EINVAL;
 	}
 	if (usb_endpoint_xfer_isoc(ep->ep.desc)) {
-		if (req->req.length > ep->ep.maxpacket)
+		if (req->req.length >
+		    ep->ep.maxpacket * usb_endpoint_maxp_mult(ep->ep.desc))
 			return -EMSGSIZE;
 	}
 
-- 
2.43.0


