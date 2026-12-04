Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64207606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 19:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=hcuq1c34
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh2DG0w0Gz2y2f;
	Sat, 05 Dec 2026 06:50:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796413854;
	cv=none; b=exbLhe3+rpkpj08uFriI+Cch9IpVHGWB5UDUUqtHG1xdV7q/unGy6B2RXaTPSP0J7JdYuzYvW5vuMaqBompa03Auy3Lscm1IWY5uvJ+9b/FITxBo6k7lDXJ0JLLBa0un0Iemcu+lpIFq4zaeoC+ZjGMHvb2RFg1BIETNH966bJMye++7SjdwmLeOjSj3arRBpwXIcyYc49Tu65+s+Oab7VOPvJVgTN9REQXscY7VCIn4v92cVhMPDfS/J6j0jJ2OFr7NsgF8jX9Vu+Yf6peRdnc2JBiuICYwPGKE+YYqzyygODg4wVQ8SPDsaQPPIVVwJEhdUAP7aDx16+Yb2PwqfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796413854; c=relaxed/relaxed;
	bh=bF0t4OsQQJ2DVmFwfIpnIEsU8RHvNIXseQ4ByfbAdVQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=UDWfhpvY2dEx5LZ713Z3WnZZnMZqqrGkv3i6CKGngVY4/48/gYAxyoXbXjmsp+uHx6XdniudxhofGFeIrSNkmUV2ehx6wZCrQHW0Hc0TqOVpJI+8YCIl8pgFCDFn3w0NA0ZkIYiBUigS7enGe2GdPLJizKs3afMAgdjeXddY8hBodvrSw5XsnmWZQ9On4Av0lNnx6tYE03C7BI4e7LaHXGEoWM7xVQABf7ALTPbHAFrHzSXkSCyedtuxzvimsD7zGWjwrlK8UvrEDhJaWGItqeh6sYSD/KRJeoGLofMwIz+GE1kkomcxN0t1KQuU2NuW1YDyWiBiiTVNhhvWMR72gw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net; dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=hcuq1c34; dkim-atps=neutral; spf=softfail (client-ip=35.89.44.33; helo=omta34.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org) smtp.mailfrom=roeck-us.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=hcuq1c34;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=softfail (domain owner discourages use of this host) smtp.mailfrom=roeck-us.net (client-ip=35.89.44.33; helo=omta34.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org)
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh2DD1rvhz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 06:50:51 +1100 (AEDT)
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id ZWSmxMvcPAR1iZZHSxCCP2; Fri, 04 Dec 2026 19:49:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZZHRxlocYXtLnZZHSxv8z5; Fri, 04 Dec 2026 19:49:18 +0000
X-Authority-Analysis: v=2.4 cv=fPQ53Yae c=1 sm=1 tr=0 ts=6b13193e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=BSsarqAAfOKWU70jPawA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=bF0t4OsQQJ2DVmFwfIpnIEsU8RHvNIXseQ4ByfbAdVQ=; b=hcuq1c34QU7RJr0rnJlbY8Q3Ez
	UQJUWz/lYLxTXeCFo3WTvxxyGOXcHUIFiFttKCODyW/73WdcBhTCUTyLHkHQPG7X1QWBIgKMevBwp
	nEMfoeJ0/zKn57CGNUGqGCRJgnMQ9DDTIR6yDRWNfnHY2CW+kLbO1M81Xf5boGWx00HwxQ1WinMvK
	bwLgPR7NSJw6xVbU9fPTZ4ym6TfhOzexfA1xc7/LaX48UTq+bkIvlPlfk3wCk6OEnQwCRp77H8i8c
	N6TOUNKzEeC+DPqUkc+BmdBkAQ+C65OPL3wcO4qo0ve0tAtRHwtxXOSlq23D3C+TE9L20v6O2wW+J
	SKM772Zw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40168 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZZHR-00000003LhG-1s2Z;
	Sat, 05 Dec 2026 01:19:17 +0530
Date: Fri, 4 Dec 2026 11:49:16 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for
 WatchdogException
Message-ID: <f22bcb6e-1c0f-492b-b15b-d32e9e4d6b26@roeck-us.net>
References: <179635170533.74470.14039483594135636314@163.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635170533.74470.14039483594135636314@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZZHR-00000003LhG-1s2Z
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40168
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 7
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIGI3s1EvXTCr+ms4tQAA5LI3Fk7L9ZC/Mb37Iht/VfMvMAZRZ3j+85/ojLbUwSSYlswHugWg803nNpQ8hOXRQrEFwWFMimVzmT3bOzTN9oyZTHQyCdb
 H1e2AuhvGo728wz+9SreXZqKPtRxQZKiDLWzecmQIZn+B6PMZiFDtaGVgTZZ3aE7QDl+50uejcT5ywS8XwtqyWwb2M7B96Wa5a21keku+ujjFgBWifzmq5QM
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:35:05AM +0800, Pengpeng Hou wrote:
> A modular Book E watchdog driver can enable watchdog interrupts, but the
> exception vectors and kernel handler currently depend on the built-in
> spelling of the driver option.
> 
> Include the matching exception handling for module configurations too.
> Keep the vector, C handler and KVM dispatch guards consistent.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 609af38f8fc0 ("powerpc/booke64: Critical and machine check exception support")
> Fixes: 6328e593c3df ("booke/bookehv: Add host crit-watchdog exception support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter

