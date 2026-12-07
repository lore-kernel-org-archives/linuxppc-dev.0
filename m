Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7D5606A326
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 06:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XkX3R3Iv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjXk52cj1z2yCR;
	Mon, 07 Dec 2026 17:48:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796626109;
	cv=none; b=Var+iFm4v9RfIY0okqHrnZBi8gJzDxYhTYxH7ednwss9xoQOZTJMkJ0GoGofzt2N3fVXgUOfZwNPEIekl4XxobPuL25iR2ewLmTg6oT3VFuRjCmSQaVETvxlY1GwxOQhtxf6F7x5gnJoiAThxtnT42V5JCsZX3P3X+joKY1Wcow3dI1SS4ik7+lreSvyiyUfhkRWCb/g154WbU0hJv55S4QLzAE0AYsrVra9ynq1r1oU3z50JvKT9mkEMM2UK55gbujfJitiGwHPmeV38oCfM5FTqpQgOK4B3aKZMAVZ/5dyhiZL/tGM0v0duNtd+3Sp9Hnrt9CX8IHyHInFwM7N6A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796626109; c=relaxed/relaxed;
	bh=PfuNepdZF5pxmTL+vbNUZoGdk5NrekgYkj/znHLMbfI=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Bf1ciG6U6dAsk4XGnJ3LC0o48N449a543YU7dl83MQWRWesNqcyRchIqAeRi2ejAo2ctApvvpfpWnBfU34xnHU0MP7hPwVQpvtD5JOTDVBGMYNchOihOxq0UNKYPObxukz8Q2fCiX9OZjgJy6y2yEZgsqIsARIxR4Q92HGr0TO79eOQvGcLZo5YXBqDzgMl6/QJhBeITBNhraUc2DDQdDSTpMzr8MIHtDlLpEFaQJZUR/tAaCmvSqFyVjbt975xR7zmfW1RwxEfQxJiQKEjC3h02f29VnH+6qCgDE2iFiqThwbs555P8NyGe7+EzOsa1/iVv5DWP+Rjo6uvXTP8TCw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XkX3R3Iv; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XkX3R3Iv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjXk42RhCz2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 17:48:28 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73U9ks1216451;
	Mon, 7 Dec 2026 06:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=PfuNep
	dZF5pxmTL+vbNUZoGdk5NrekgYkj/znHLMbfI=; b=XkX3R3Ivda7TlNeYZzrnbD
	67KH5dDknt/stJEzsv9/9ViCZYB2aH0nCo3BXNcaYgyPhzUgmD8CFa4a+WnJO2hU
	ZO5uvGpEW2+vPcEy5ARja0d+IVpcBepGm0qJzG0gLE0LLYeptvHce+LW4ubao0Dn
	aH3WHAuNyLv8PRDp2x4LcIKaZ0Fko5t85RC8iKnILlK9+0ZTRDCHS3zspoqYtKo9
	L4m1jNoEU0XaFTEguycA4L44MKEdtb6idF4TrWGwK6PGE5Jrlrg2eaGsveAFjQRz
	JxTnZxut/D0cHspWBLi11xW3R8CnptuBnDUHPL4tUXKMDwMARm7uKkpZlnuVi5IQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca42yjtr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:48:11 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73Yb8x1945224;
	Mon, 7 Dec 2026 06:48:10 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxkrcj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:48:10 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B76m6al48955758
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 06:48:06 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 525A32004E;
	Mon,  7 Dec 2026 06:48:06 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 76C0220043;
	Mon,  7 Dec 2026 06:48:03 +0000 (GMT)
Received: from [9.39.24.68] (unknown [9.39.24.68])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 06:48:03 +0000 (GMT)
Message-ID: <ff840aed-35ff-483d-9eaa-62c9c6fd64d2@linux.ibm.com>
Date: Mon, 7 Dec 2026 12:18:02 +0530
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
Subject: Re: [PATCH v2] powerpc/trace: Print hcall names instead of opcode
To: Gautam Menghani <gautam@linux.ibm.com>, maddy@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, atrajeev@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261203133921.1080661-1-gautam@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261203133921.1080661-1-gautam@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfX5t1TM1lHjrhe
 27Yoqhv+HlEJA5e18mUaAR65lV8yioc4E8O8oiVTQu9l0yfx24Qc/LXJdiKhIaaEMz490E5l+fA
 qh7j31Ny1mnXDXJrLxanWykrgyC4eKhITlzfKRhI3yaq1V8xoF2WzUCAqrmTP1N7XrjCf824loa
 Qd64BV/zETLyrfxflN7LWHxr4asq/f5ihxEEu4WEqjsy2gNRLipbMzV4ctQ6zBB64Lo74ACE2UQ
 tRJ6bD3xGMxGfLQsuvp9+4EXjaEO92cE2pWjzTrn33NOPKM+8uilC1W1ejKHJnOFXf9Fx4YwTKp
 Q0rwkHAA6sRc4B1ADIHe4o+nziHhuqBc3/IprplBPierqzWAiIxsnRC4UFUSwaCQlyDVbWPkSuU
 gQxzsHzJqaSZ5KvZDG8vBMyU9YZz8yXqFnX2Mz0JMhO42t9NdlK6aPHp+TAcaYlDiBlkHJSrcmx
 coAaX7FK87kgylY31fQ==
X-Proofpoint-GUID: SPu_eIpJUHDI2LFbnR6YaBSD1zZnH2J-
X-Proofpoint-ORIG-GUID: MMe5x2BAmIgkLOom0qrsGE_uN1zCFSHo
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1656ab cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=mHLjjSLm-yrrmZWMWi0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfXy36dZR/wk74A
 ykZx4TAxMHnYzpFoscEXq14Nr76lNXojnllMmqdkFfdvTQUi81AOZjniPYlrDunj8rE8AOR+m26
 Io3gF617Pnb8Ps4NSOrxXRIFG02Fe/Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070015
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 7:09 PM, Gautam Menghani wrote:
> The tracepoints for hcall entry/exit currently dump the numeric opcode,
> which is hard to decipher.
> 
>   # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>   # perf script | head -n 2
>   qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=1136
>   qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=1148
> 
> Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
> and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.
> 
>   # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>   # perf script | head -n 2
>   swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=H_RTAS
>   swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=H_RTAS retval=0
> 
> Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

