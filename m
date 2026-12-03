Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E16606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 06:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jzBvUGjR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg4sR3yMWz2xL4;
	Thu, 03 Dec 2026 17:46:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796280379;
	cv=none; b=mxRao/KVS8JIpvueUj3NKPtwT8ON4p+DM9FkSxvyoov0+KpnJuZyunjAHJZQSw3ExWVzmKDyivHk41MSoEhfa7AGLQiDXvlUtX92dhlYtLJRtFbp+0EKuBoSpeAdkOMwrWdHwITZU0GGmbBDoF9ccwtMSF5zxMXkuvCQMbB6VYjOSSeo72UPXhNXBKRka0Y9IXz8c1JIriDy5SPk3+dVErOMChyAjx3JdsQL+9ZuAdpHiaOKOwIspyhc1jAxIYLCr4fBpBvqAuCRzHFcepkqah3Uh1W5mGIVJYg8TLa7vZUSCe0AajcBigMtGlTaQLHV5CbqxhaDH+oGfXnZLN74jg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796280379; c=relaxed/relaxed;
	bh=XjVMcA8cpcoZDrzhguijPI7oshSQ9srmGcNv9XWYVoQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=TM9a6RnwRIa71Hz4HsbTu+v0b5/T2yFaU/gm/hl/25yu3YDHSugJIe9C7eM53Yyvq7YP05Dc7rpNI/9WodNLBNPtoqkZsMYa7BM7eLRLb6LtrK4TjFRggp+fFmELOrh7hY2iTYBbEZVOb5S8LTcExCHJpFDdhpyrCXhfTdGLAOM8svEPt3xhb+5GRwI0KemDNnuGQ+PtSqvGKDjzDvpZi5SLGpSutm5iq/9cogNZ94HwG5VYdJJKg/hfPpoglRVPgEI1mP6WxRUS19H6GnY37SFsLpiW4p39PrEfCccuqBc6HtHr3aU15B+tOnidE2SkxpEkFOkuUfDmS92u0n/3GA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jzBvUGjR; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jzBvUGjR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg4sQ44Fdz2xKQ
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 17:46:18 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B335TFn630240;
	Thu, 3 Dec 2026 06:46:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=XjVMcA8cpcoZDrzhguijP
	I7oshSQ9srmGcNv9XWYVoQ=; b=jzBvUGjRWekjeyH1oVyPHHrMUy0UFN8RZqCo7
	nK49baedLKPpdxGHUWe6KY7nSy+AWF7KC2kiL1Zl12jtZ9m5S1k+y2XUFijrrOUL
	kYKI1/Owyg2lFVSku7YX610p15/1EBCr20GWCHSn8gN5xCrGUh6muQ3xuHP7qsjD
	9ZzxbH2a9pIYS7vwnZE80p8Txsy3bK23qdxtJ8nyGxeZB+G1YY4UXB9UPC6+K+D9
	+xtNZl6QcNWTNJ40AW2QaRssGPu9CrEmH+Q6CYpoGI9ebFA8BkYNLTPeZpzCe8Wn
	Wy36YHqu/zeRUXGsAOvOpKLMt/+vynPlTS7kNO6V9LETcot8A==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtdjag-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 06:46:14 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B334Z0k4012955;
	Thu, 3 Dec 2026 06:46:13 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnrb01-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 06:46:13 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B36kCSZ23396976
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 06:46:12 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6A4A35805D;
	Thu,  3 Dec 2026 06:46:12 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 760A158058;
	Thu,  3 Dec 2026 06:46:09 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Thu,  3 Dec 2026 06:46:09 +0000 (GMT)
Date: Thu, 3 Dec 2026 12:16:07 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: Brian Johannesmeyer <bjohannesmeyer@gmail.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Revert "scripts/faddr2line: Combine three readelf calls
 into one"
Message-ID: <axEQL1m8J67r2YcO@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20260905012449.3872882-2-srikar@linux.ibm.com>
 <aqhDm60zSZIazrnC@jpoimboe>
 <aqiqScJg8Ey5QnKl@linux.ibm.com>
 <axDyXQcsAIA7O7v9@jpoimboe>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <axDyXQcsAIA7O7v9@jpoimboe>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: AGZ2jfbOiJ_rodqxFZWG1uO43x30EQSr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX5EJYJTqYkB2J
 0oG3jzxDsrIGg3Zqiw+y+dOdaXSBHXpbI/+YfJTYaxSkTd5xlLs2N84BuEX4V26LIs5t6mj7n6K
 XT1ZFz4NviCMQUfV46NVU6MkLXI2tjeMciL4Dy8f75LVquSXRxRWAqRbZHF2XUaN4KyZCFDPZdh
 ocUZMDRbzlnkALgvKjyMTSGPVl8TSyuoAH+T7eXeFPrZgclhfDFItzQ4WB9ruI16vBMWhnJ5sam
 ZV2DYp4S3vqlrVqIVnN7k8mkGysld98lWU0GndVNxRgEC6jbtNbIBv7VYxpKKUmzG6a2/R3o5Qn
 yKdc1mCYhQSShzfgm6e0VQdzedm0Lo+lGyaKsn5dTLiu5QXH9HJlrEOxLNcbbbiF6qI4LtoECRR
 4waPm0TtIKWqlfIcX2hO2F4MnqECAGY7Mv4hvcdiXkphSph9tCrqPjl6t92dq4uXd2acVpQemWw
 SsqqCXMSccnAVihWPTg==
X-Proofpoint-GUID: XYkNXsvevegf1QTp_cnRM-VuGTOHlXkP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfXxHmvxUXmR16x
 iRbTJhrc+9wwvQx6bD2+JRByx1PS38X8WnuvzNqzHGEwUD/Ps51pY4XQZoQ0AfTQ5HfnXAB9HT+
 zwMKxRCc+M+86IPxKMyOFEKMs+DZH7s=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b111036 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=HkoA1gvM_uc6Z5P5ou0A:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Josh Poimboeuf <jpoimboe@kernel.org> [2026-12-02 20:49:52]:

> > As you can see, the last executed line line is
> > 
> > ELF_SECHEADERS=$(sed -n '/There are [0-9]* section headers, starting at offset\|Section Headers:/,$p' "$tmpfile" | sed -n '/Symbol table .* contains [0-9]* entries:/q;p')
> > which it self is called from run_readelf
> > 
> > since sed -o errexit is set in the script, sed returns an non-zero error
> > and that causes the script to exit if the line is not found.
> 
> Hm... since it's a silent failure it really seems like a pipefail.
> 
> Can you run "echo $" immediately after the script to get the exit code?

echo $? returned 141 which meant the script failed due to SIGPIPE.

> And then after that, change the ELF_SECHEADERS line to:
> 
> ELF_SECHEADERS=$(sed -n '/There are [0-9]* section headers, starting at offset\|Section Headers:/,$p' "$tmpfile" | sed -n '/Symbol table .* contains [0-9]* entries:/q;p'; echo "PIPESTATUS=${PIPESTATUS[*]} SHELLOPTS=$SHELLOPTS" >&2)
> 

faddr2line output with this change.

./scripts/faddr2line build/master/vmlinux __switch_to+0xfc/0x190 ; echo $?
braceexpand:hashall:interactive-comments:pipefail
PIPESTATUS=141 0
+SHELLOPTS=braceexpand:hashall:interactive-comments:nounset:pipefail
__switch_to+0xfc/0x190:
__switch_to at arch/powerpc/kernel/process.c:1351


Then I looked at why faddr2line is showing pipefail but not on my shell.
So apparently I have a BASH_ENV pointing to a file that has set -o pipefail.

Once I unset BASH_ENV, faddr2line works again.

> and then run again and see what is shown for PIPESTATUS and SHELLOPTS.
> 
> -- 
> Josh

-- 
Thanks and Regards
Srikar Dronamraju

